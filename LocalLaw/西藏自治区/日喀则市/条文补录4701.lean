import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《日喀则市城市公园管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b202c66a34987
原文节选
第六条（节选）　市、县人民政府可以指定或者通过政府购买服务方式确定管理单位，负责城市公园的日常管理和服务工作。
层级权限核对
-/
def check_59fb2faa2dd2_6 : Rule :=
  ⟨"市、县人民政府", [.city, .county], none, false, .power, "指定或者通过政府购买服务方式确定管理单位，负责城市公园的日常管理和服务工作"⟩
theorem rule_59fb2faa2dd2_6 (e : Evidence) :
    review check_59fb2faa2dd2_6 e = .differentLevel ↔
    (e check_59fb2faa2dd2_6).area = .yes ∧ ∃ k, (e check_59fb2faa2dd2_6).category = some k ∧
      k ∉ check_59fb2faa2dd2_6.named := other_level_iff check_59fb2faa2dd2_6 e
example : tests check_59fb2faa2dd2_6 =
    [.differentLevel, .empowered, .differentLevel, .differentLevel, .empowered, .differentLevel, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《日喀则市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a6829a810b5a
原文节选
第八条（节选）　市、县（区）人民政府应当对在城镇排水与污水处理工作中做出突出贡献的单位和个人，给予表彰和奖励。
层级履行核对
-/
def check_923ae85274b8_8 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "对在城镇排水与污水处理工作中做出突出贡献的单位和个人，给予表彰和奖励"⟩
theorem rule_923ae85274b8_8 (e : Evidence) :
    review check_923ae85274b8_8 e = .differentLevel ↔
    (e check_923ae85274b8_8).area = .yes ∧ ∃ k, (e check_923ae85274b8_8).category = some k ∧
      k ∉ check_923ae85274b8_8.named := other_level_iff check_923ae85274b8_8 e
example : tests check_923ae85274b8_8 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《日喀则市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193c8b6678a1f78
原文节选
第二十二条（节选）　市、县（区）人民政府水行政主管部门应当在出让河道采砂权七个工作日内向取得河道采砂权的单位或者个人发放河道采砂许可证。
层级履行核对
-/
def check_014df20eb905_22 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "水行政主管部门"), false, .duty, "在出让河道采砂权七个工作日内向取得河道采砂权的单位或者个人发放河道采砂许可证"⟩
theorem rule_014df20eb905_22 (e : Evidence) :
    review check_014df20eb905_22 e = .differentLevel ↔
    (e check_014df20eb905_22).area = .yes ∧ ∃ k, (e check_014df20eb905_22).category = some k ∧
      k ∉ check_014df20eb905_22.named := other_level_iff check_014df20eb905_22 e
example : tests check_014df20eb905_22 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《日喀则市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193c8b6678a1f78
原文节选
第二十六条（节选）　市、县（区）人民政府应当将河道采砂管理纳入河（湖）长制工作职责，建立河道采砂管理的督查、通报、考核、问责制度，处理和解决河道采砂管理中的重大问题。
层级履行核对
-/
def check_014df20eb905_26 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "将河道采砂管理纳入河（湖）长制工作职责，建立河道采砂管理的督查、通报、考核、问责制度，处理和解决河道采砂管理中的重大问题"⟩
theorem rule_014df20eb905_26 (e : Evidence) :
    review check_014df20eb905_26 e = .differentLevel ↔
    (e check_014df20eb905_26).area = .yes ∧ ∃ k, (e check_014df20eb905_26).category = some k ∧
      k ∉ check_014df20eb905_26.named := other_level_iff check_014df20eb905_26 e
example : tests check_014df20eb905_26 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《日喀则市犬只管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a679092d0b31
原文节选
第三十三条（节选）　市、县人民政府应当设立犬只收容中心，集中收容本辖区内的走失的犬只、无证或者遗弃的犬只、养犬人送交的犬只、暂扣或者没收的犬只，并依照相关规定建立无害化处理场所。
层级履行核对
-/
def check_9595ac088bfd_33 : Rule :=
  ⟨"市、县人民政府", [.city, .county], none, false, .duty, "设立犬只收容中心，集中收容本辖区内的走失的犬只、无证或者遗弃的犬只、养犬人送交的犬只、暂扣或者没收的犬只，并依照相关规定建立无害化处理场所"⟩
theorem rule_9595ac088bfd_33 (e : Evidence) :
    review check_9595ac088bfd_33 e = .differentLevel ↔
    (e check_9595ac088bfd_33).area = .yes ∧ ∃ k, (e check_9595ac088bfd_33).category = some k ∧
      k ∉ check_9595ac088bfd_33.named := other_level_iff check_9595ac088bfd_33 e
example : tests check_9595ac088bfd_33 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《日喀则市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765b781060f2e
原文节选
第二十二条（节选）　市、县（区）人民政府应当对非物质文化遗产资源丰富、代表性项目集中、特色鲜明、形式和内涵保持相对完整、自然生态环境和人文环境较好的传统村镇、街区等特定区域，实施区域性整体保护。
层级履行核对
-/
def check_42c965811658_22 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "对非物质文化遗产资源丰富、代表性项目集中、特色鲜明、形式和内涵保持相对完整、自然生态环境和人文环境较好的传统村镇、街区等特定区域，实施区域性整体保护"⟩
theorem rule_42c965811658_22 (e : Evidence) :
    review check_42c965811658_22 e = .differentLevel ↔
    (e check_42c965811658_22).area = .yes ∧ ∃ k, (e check_42c965811658_22).category = some k ∧
      k ∉ check_42c965811658_22.named := other_level_iff check_42c965811658_22 e
example : tests check_42c965811658_22 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
