import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《湖州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd5eddab0833
原文节选
第四十七条（节选）　地方性法规被修改的，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_1a654801c6bd_47 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的地方性法规文本"⟩
theorem rule_1a654801c6bd_47 (e : Evidence) :
    (review check_1a654801c6bd_47 e = present check_1a654801c6bd_47.mode ↔ eligible check_1a654801c6bd_47 e ∧
      e.confirms check_1a654801c6bd_47.conduct = .yes ∧ e.refutes check_1a654801c6bd_47.conduct = .no) ∧
    (review check_1a654801c6bd_47 e = absent check_1a654801c6bd_47.mode ↔ eligible check_1a654801c6bd_47 e ∧
      e.confirms check_1a654801c6bd_47.conduct = .no ∧ e.refutes check_1a654801c6bd_47.conduct = .yes) ∧
    (review check_1a654801c6bd_47 e = .conflict ↔ eligible check_1a654801c6bd_47 e ∧
      e.confirms check_1a654801c6bd_47.conduct = .yes ∧ e.refutes check_1a654801c6bd_47.conduct = .yes) :=
  outcomes check_1a654801c6bd_47 e
example : tests check_1a654801c6bd_47 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b29a44e32b9
原文节选
第十一条（节选）　城市、镇建成区内携犬出户的，应当由成年人采用牵引带牵引等方式约束犬只，并及时清除所携犬只的粪便。
应为事项正反记录核对
-/
def check_e82a6e792077_11 : Rule :=
  ⟨"城市、镇建成区内携犬出户的，", .duty, "由成年人采用牵引带牵引等方式约束犬只，并及时清除所携犬只的粪便"⟩
theorem rule_e82a6e792077_11 (e : Evidence) :
    (review check_e82a6e792077_11 e = present check_e82a6e792077_11.mode ↔ eligible check_e82a6e792077_11 e ∧
      e.confirms check_e82a6e792077_11.conduct = .yes ∧ e.refutes check_e82a6e792077_11.conduct = .no) ∧
    (review check_e82a6e792077_11 e = absent check_e82a6e792077_11.mode ↔ eligible check_e82a6e792077_11 e ∧
      e.confirms check_e82a6e792077_11.conduct = .no ∧ e.refutes check_e82a6e792077_11.conduct = .yes) ∧
    (review check_e82a6e792077_11 e = .conflict ↔ eligible check_e82a6e792077_11 e ∧
      e.confirms check_e82a6e792077_11.conduct = .yes ∧ e.refutes check_e82a6e792077_11.conduct = .yes) :=
  outcomes check_e82a6e792077_11 e
example : tests check_e82a6e792077_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖州市智能网联车辆产业创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bae7cbf4adc
原文节选
第三条（节选）　智能网联车辆产业创新发展应当坚持政府引导、市场主导，创新驱动、开放协同，安全有序、包容审慎的原则，符合国家有关产业政策和市场准入要求。
应为事项正反记录核对
-/
def check_88b65eb38de8_3 : Rule :=
  ⟨"智能网联车辆产业创新发展", .duty, "坚持政府引导、市场主导，创新驱动、开放协同，安全有序、包容审慎的原则，符合国家有关产业政策和市场准入要求"⟩
theorem rule_88b65eb38de8_3 (e : Evidence) :
    (review check_88b65eb38de8_3 e = present check_88b65eb38de8_3.mode ↔ eligible check_88b65eb38de8_3 e ∧
      e.confirms check_88b65eb38de8_3.conduct = .yes ∧ e.refutes check_88b65eb38de8_3.conduct = .no) ∧
    (review check_88b65eb38de8_3 e = absent check_88b65eb38de8_3.mode ↔ eligible check_88b65eb38de8_3 e ∧
      e.confirms check_88b65eb38de8_3.conduct = .no ∧ e.refutes check_88b65eb38de8_3.conduct = .yes) ∧
    (review check_88b65eb38de8_3 e = .conflict ↔ eligible check_88b65eb38de8_3 e ∧
      e.confirms check_88b65eb38de8_3.conduct = .yes ∧ e.refutes check_88b65eb38de8_3.conduct = .yes) :=
  outcomes check_88b65eb38de8_3 e
example : tests check_88b65eb38de8_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖州市绿色航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28f72e4168
原文节选
第十七条（节选）　市、区县人民政府应当围绕港口、产业、城市融合发展，拓展现代物流服务和高端航运服务功能，加快家居、建材等传统适水产业绿色转型，引导新能源、新材料、高端装备等新兴适水产业临港集聚，构建现代化临港产业体系。
应为事项正反记录核对
-/
def check_52f1fd04151d_17 : Rule :=
  ⟨"市、区县人民政府", .duty, "围绕港口、产业、城市融合发展，拓展现代物流服务和高端航运服务功能，加快家居、建材等传统适水产业绿色转型，引导新能源、新材料、高端装备等新兴适水产业临港集聚，构建现代化临港产业体系"⟩
theorem rule_52f1fd04151d_17 (e : Evidence) :
    (review check_52f1fd04151d_17 e = present check_52f1fd04151d_17.mode ↔ eligible check_52f1fd04151d_17 e ∧
      e.confirms check_52f1fd04151d_17.conduct = .yes ∧ e.refutes check_52f1fd04151d_17.conduct = .no) ∧
    (review check_52f1fd04151d_17 e = absent check_52f1fd04151d_17.mode ↔ eligible check_52f1fd04151d_17 e ∧
      e.confirms check_52f1fd04151d_17.conduct = .no ∧ e.refutes check_52f1fd04151d_17.conduct = .yes) ∧
    (review check_52f1fd04151d_17 e = .conflict ↔ eligible check_52f1fd04151d_17 e ∧
      e.confirms check_52f1fd04151d_17.conduct = .yes ∧ e.refutes check_52f1fd04151d_17.conduct = .yes) :=
  outcomes check_52f1fd04151d_17 e
example : tests check_52f1fd04151d_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖州市绿色航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28f72e4168
原文节选
第三十三条（节选）　市、区县人民政府应当建立健全与周边地区的协作机制，全面融入长三角综合交通网，深化内河航运与沿海大港联动，推进绿色航运产业发展、科技创新、信息共享、项目实施、执法协同等方面的合作。
应为事项正反记录核对
-/
def check_52f1fd04151d_33 : Rule :=
  ⟨"市、区县人民政府", .duty, "建立健全与周边地区的协作机制，全面融入长三角综合交通网，深化内河航运与沿海大港联动，推进绿色航运产业发展、科技创新、信息共享、项目实施、执法协同等方面的合作"⟩
theorem rule_52f1fd04151d_33 (e : Evidence) :
    (review check_52f1fd04151d_33 e = present check_52f1fd04151d_33.mode ↔ eligible check_52f1fd04151d_33 e ∧
      e.confirms check_52f1fd04151d_33.conduct = .yes ∧ e.refutes check_52f1fd04151d_33.conduct = .no) ∧
    (review check_52f1fd04151d_33 e = absent check_52f1fd04151d_33.mode ↔ eligible check_52f1fd04151d_33 e ∧
      e.confirms check_52f1fd04151d_33.conduct = .no ∧ e.refutes check_52f1fd04151d_33.conduct = .yes) ∧
    (review check_52f1fd04151d_33 e = .conflict ↔ eligible check_52f1fd04151d_33 e ∧
      e.confirms check_52f1fd04151d_33.conduct = .yes ∧ e.refutes check_52f1fd04151d_33.conduct = .yes) :=
  outcomes check_52f1fd04151d_33 e
example : tests check_52f1fd04151d_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖州市绿色金融促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc0b4bf271d29
原文节选
第二十六条（节选）　银行业金融机构应当加快实现自身运营和投融资业务碳中和。
应为事项正反记录核对
-/
def check_27125dec9468_26 : Rule :=
  ⟨"银行业金融机构", .duty, "加快实现自身运营和投融资业务碳中和"⟩
theorem rule_27125dec9468_26 (e : Evidence) :
    (review check_27125dec9468_26 e = present check_27125dec9468_26.mode ↔ eligible check_27125dec9468_26 e ∧
      e.confirms check_27125dec9468_26.conduct = .yes ∧ e.refutes check_27125dec9468_26.conduct = .no) ∧
    (review check_27125dec9468_26 e = absent check_27125dec9468_26.mode ↔ eligible check_27125dec9468_26 e ∧
      e.confirms check_27125dec9468_26.conduct = .no ∧ e.refutes check_27125dec9468_26.conduct = .yes) ∧
    (review check_27125dec9468_26 e = .conflict ↔ eligible check_27125dec9468_26 e ∧
      e.confirms check_27125dec9468_26.conduct = .yes ∧ e.refutes check_27125dec9468_26.conduct = .yes) :=
  outcomes check_27125dec9468_26 e
example : tests check_27125dec9468_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
