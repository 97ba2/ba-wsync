local QBCore = exports[Config.Core]:GetCoreObject()

if Config.EnableCommand then
    RegisterCommand('w&t', function()
    TriggerEvent('ba-wsync:Openmenu')
    end, false)
end


RegisterNetEvent('ba-wsync:Openmenu',function()
    exports[Config.Menu]:openMenu({
        {
            header = Config.ServerName,
            icon = 'fa-solid fa-user',
            params = {
                event = "ba-wsync:openMenu",
                args = {
                }
            }
        },
        {
            header = 'Time',
            icon = 'fa-solid fa-clock',
            params = {
                event = "ba-wsync:Time:Openmenu",
                args = {
                }
            }
        },
        {
            header = 'Weather',
            icon = 'fa-solid fa-cloud',
            params = {
                event = "ba-wsync:Weather:Openmenu",
                args = {
                }
            }
        },
        {
            header = "Leave",
            icon = 'fa-solid fa-circle-xmark',
            params = {
                event = "",
                args = {
                }
            }
        },
    })
end)


RegisterNetEvent('ba-wsync:Time:Openmenu',function()
    exports[Config.Menu]:openMenu({
        {
            header = Config.ServerName,
            icon = 'fa-solid fa-user',
            params = {
                event = "ba-wsync:Time:Openmenu",
                args = {
                }
            }
        },
        {
            header = 'Time 1',
            icon = 'fa-solid fa-clock',
            params = {
                event = "ba-wsync:Time:Change",
                args = {
                    time = 2
                }
            }
        },
        {
            header = 'Time 2',
            icon = 'fa-solid fa-clock',
            params = {
                event = "ba-wsync:Time:Change",
                args = {
                    time = 5
                }
            }
        },
        {
            header = 'Time 3',
            icon = 'fa-solid fa-clock',
            params = {
                event = "ba-wsync:Time:Change",
                args = {
                    time = 8
                }
            }
        },
        {
            header = 'Time 4',
            icon = 'fa-solid fa-clock',
            params = {
                event = "ba-wsync:Time:Change",
                args = {
                    time = 11
                }
            }
        },
        {
            header = 'Time 5',
            icon = 'fa-solid fa-clock',
            params = {
                event = "ba-wsync:Time:Change",
                args = {
                    time = 14
                }
            }
        },
        {
            header = 'Time 6',
            icon = 'fa-solid fa-clock',
            params = {
                event = "ba-wsync:Time:Change",
                args = {
                    time = 17
                }
            }
        },
        {
            header = 'Time 7',
            icon = 'fa-solid fa-clock',
            params = {
                event = "ba-wsync:Time:Change",
                args = {
                    time = 20
                }
            }
        },
        {
            header = 'Time 8',
            icon = 'fa-solid fa-clock',
            params = {
                event = "ba-wsync:Time:Change",
                args = {
                    time = 23
                }
            }
        },
        {
            header = "Return",
            icon = 'fa-solid fa-arrow-right',
            params = {
                event = "ba-wsync:Openmenu",
                args = {
                }
            }
        },
        {
            header = "Leave",
            icon = 'fa-solid fa-circle-xmark',
            params = {
                event = "",
                args = {
                }
            }
        },
    })
end)

RegisterNetEvent('ba-wsync:Weather:Openmenu',function()
    exports[Config.Menu]:openMenu({
        {
            header = Config.ServerName,
            icon = 'fa-solid fa-user',
            params = {
                event = "ba-wsync:Weather:Openmenu",
                args = {
                }
            }
        },
        {
            header = 'Clear',
            icon = 'fa-solid fa-clock',
            params = {
                event = "ba-wsync:Weather:Change",
                args = {
                    weather = 'CLEAR'
                }
            }
        },
        {
            header = 'Extra Sunny',
            icon = 'fa-solid fa-clock',
            params = {
                event = "ba-wsync:Weather:Change",
                args = {
                    weather = 'EXTRASUNNY'
                }
            }
        },
        {
            header = 'Rain',
            icon = 'fa-solid fa-clock',
            params = {
                event = "ba-wsync:Weather:Change",
                args = {
                    weather = 'RAIN'
                }
            }
        },
        {
            header = 'Thunder',
            icon = 'fa-solid fa-clock',
            params = {
                event = "ba-wsync:Weather:Change",
                args = {
                    weather = 'THUNDER'
                }
            }
        },
        {
            header = 'Snow',
            icon = 'fa-solid fa-clock',
            params = {
                event = "ba-wsync:Weather:Change",
                args = {
                    weather = 'XMAS'
                }
            }
        },
        {
            header = 'Halloween',
            icon = 'fa-solid fa-clock',
            params = {
                event = "ba-wsync:Weather:Change",
                args = {
                    weather = 'HALLOWEEN'
                }
            }
        },
        {
            header = "Return",
            icon = 'fa-solid fa-arrow-right',
            params = {
                event = "ba-wsync:Openmenu",
                args = {
                }
            }
        },
        {
            header = "Leave",
            icon = 'fa-solid fa-circle-xmark',
            params = {
                event = "",
                args = {
                }
            }
        },
    })
end)

RegisterNetEvent('ba-wsync:Time:Change',function(data)
    NetworkOverrideClockTime(data.time, 0, 0)
    TriggerEvent('ba-wsync:Time:Openmenu')
end)

RegisterNetEvent('ba-wsync:Weather:Change',function(data)
    SetOverrideWeather(data.weather)
    TriggerEvent('ba-wsync:Weather:Openmenu')
end)

if Config.EnableKey then
    RegisterKeyMapping('w&t', 'Open Weather Menu', 'keyboard', Config.Key)
end
