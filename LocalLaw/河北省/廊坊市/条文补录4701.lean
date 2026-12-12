import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《廊坊市公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45cc82760af5
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当整合应急资源，分级分类组建公共卫生应急处置队伍，建立信息数据库，实行动态管理。
层级履行核对
-/
def check_e6dcb20bf463_26 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "整合应急资源，分级分类组建公共卫生应急处置队伍，建立信息数据库，实行动态管理"⟩
theorem rule_e6dcb20bf463_26 (e : Evidence) :
    review check_e6dcb20bf463_26 e = .differentLevel ↔
    (e check_e6dcb20bf463_26).area = .yes ∧ ∃ k, (e check_e6dcb20bf463_26).category = some k ∧
      k ∉ check_e6dcb20bf463_26.named := other_level_iff check_e6dcb20bf463_26 e
example : tests check_e6dcb20bf463_26 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《廊坊市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179076241695f6a
原文节选
第二十二条（节选）　市、县（市、区）人民政府可以规定禁止遛犬的区域和时间，并设立标识，向社会公布。
层级权限核对
-/
def check_c37eababe586_22 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .power, "规定禁止遛犬的区域和时间，并设立标识，向社会公布"⟩
theorem rule_c37eababe586_22 (e : Evidence) :
    review check_c37eababe586_22 e = .differentLevel ↔
    (e check_c37eababe586_22).area = .yes ∧ ∃ k, (e check_c37eababe586_22).category = some k ∧
      k ∉ check_c37eababe586_22.named := other_level_iff check_c37eababe586_22 e
example : tests check_c37eababe586_22 =
    [.differentLevel, .empowered, .differentLevel, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《廊坊市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034aed7e81463
原文节选
第二十二条（节选）　县（市、区）人民政府应当因地制宜推进厕所粪污分散处理、集中处理或者接入污水管网统一处理，推动农村厕所粪污减量化、无害化处理和资源化利用。
层级履行核对
-/
def check_863980df5f08_22 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "因地制宜推进厕所粪污分散处理、集中处理或者接入污水管网统一处理，推动农村厕所粪污减量化、无害化处理和资源化利用"⟩
theorem rule_863980df5f08_22 (e : Evidence) :
    review check_863980df5f08_22 e = .differentLevel ↔
    (e check_863980df5f08_22).area = .yes ∧ ∃ k, (e check_863980df5f08_22).category = some k ∧
      k ∉ check_863980df5f08_22.named := other_level_iff check_863980df5f08_22 e
example : tests check_863980df5f08_22 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《廊坊市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034aed7e81463
原文节选
第三十条（节选）　县（市、区）人民政府应当统筹协调相关部门及电力、电视、通信、燃气等各类管线运营单位合理规划建设管线，定期维护，及时对有安全隐患或者影响村容村貌的管线进行整治。
层级履行核对
-/
def check_863980df5f08_30 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "统筹协调相关部门及电力、电视、通信、燃气等各类管线运营单位合理规划建设管线，定期维护，及时对有安全隐患或者影响村容村貌的管线进行整治"⟩
theorem rule_863980df5f08_30 (e : Evidence) :
    review check_863980df5f08_30 e = .differentLevel ↔
    (e check_863980df5f08_30).area = .yes ∧ ∃ k, (e check_863980df5f08_30).category = some k ∧
      k ∉ check_863980df5f08_30.named := other_level_iff check_863980df5f08_30 e
example : tests check_863980df5f08_30 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《廊坊市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857635f62c5d00
原文节选
第三十三条（节选）　市、县（市、区）人民政府应当发展农村客运，参照城市公交政策制定农村客运优惠政策和政府补贴政策，建立健全农村客运网络体系。
层级履行核对
-/
def check_3fee6be7c462_33 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "发展农村客运，参照城市公交政策制定农村客运优惠政策和政府补贴政策，建立健全农村客运网络体系"⟩
theorem rule_3fee6be7c462_33 (e : Evidence) :
    review check_3fee6be7c462_33 e = .differentLevel ↔
    (e check_3fee6be7c462_33).area = .yes ∧ ∃ k, (e check_3fee6be7c462_33).category = some k ∧
      k ∉ check_3fee6be7c462_33.named := other_level_iff check_3fee6be7c462_33 e
example : tests check_3fee6be7c462_33 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《廊坊市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600912d026cb
原文节选
第十五条（节选）　市、县（市、区）人民政府及其有关部门应当在不占用永久基本农田前提下，按照国家有关规定，加快推进公路、铁路、河渠堤岸等廊道绿化，合理配置树种林种，乔灌花立体搭配，提高生态功能和景观效果。
层级履行核对
-/
def check_ed712c418b8c_15 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "在不占用永久基本农田前提下，按照国家有关规定，加快推进公路、铁路、河渠堤岸等廊道绿化，合理配置树种林种，乔灌花立体搭配，提高生态功能和景观效果"⟩
theorem rule_ed712c418b8c_15 (e : Evidence) :
    review check_ed712c418b8c_15 e = .differentLevel ↔
    (e check_ed712c418b8c_15).area = .yes ∧ ∃ k, (e check_ed712c418b8c_15).category = some k ∧
      k ∉ check_ed712c418b8c_15.named := other_level_iff check_ed712c418b8c_15 e
example : tests check_ed712c418b8c_15 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《廊坊市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600912d026cb
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当根据国土绿化规划和年度国土绿化任务，在本级财政年度预算中合理安排公共绿化建设和养护管理资金，同时采取措施多渠道筹集资金，引导社会资金投向国土绿化，保障国土绿化需要。
层级履行核对
-/
def check_ed712c418b8c_21 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "根据国土绿化规划和年度国土绿化任务，在本级财政年度预算中合理安排公共绿化建设和养护管理资金，同时采取措施多渠道筹集资金，引导社会资金投向国土绿化，保障国土绿化需要"⟩
theorem rule_ed712c418b8c_21 (e : Evidence) :
    review check_ed712c418b8c_21 e = .differentLevel ↔
    (e check_ed712c418b8c_21).area = .yes ∧ ∃ k, (e check_ed712c418b8c_21).category = some k ∧
      k ∉ check_ed712c418b8c_21.named := other_level_iff check_ed712c418b8c_21 e
example : tests check_ed712c418b8c_21 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《廊坊市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198411ad9019863372bd82c0f
原文节选
第四条（节选）　市、县级人民政府应当创造良好的快递业营商环境，支持经营快递业务的企业创新商业模式和服务方式，建立健全快递业促进政策，推动快递业与本市经济社会协调发展。
层级履行核对
-/
def check_f974640b952f_4 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "创造良好的快递业营商环境，支持经营快递业务的企业创新商业模式和服务方式，建立健全快递业促进政策，推动快递业与本市经济社会协调发展"⟩
theorem rule_f974640b952f_4 (e : Evidence) :
    review check_f974640b952f_4 e = .differentLevel ↔
    (e check_f974640b952f_4).area = .yes ∧ ∃ k, (e check_f974640b952f_4).category = some k ∧
      k ∉ check_f974640b952f_4.named := other_level_iff check_f974640b952f_4 e
example : tests check_f974640b952f_4 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
