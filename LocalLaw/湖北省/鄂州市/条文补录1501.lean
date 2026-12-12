import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《鄂州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df4bb1447da
原文节选
第十条（节选）　鼓励施工单位在施工现场就地利用建筑垃圾。
鼓励事项
-/
def check_e953b6735b21_10 : Rule := ⟨.encourage, "", none, "施工单位在施工现场就地利用建筑垃圾"⟩
theorem rule_e953b6735b21_10 (e : Evidence) (c : Claim) :
    review check_e953b6735b21_10 e c = .matchesText ↔ applies check_e953b6735b21_10 e c :=
  matches_iff check_e953b6735b21_10 e c
example : tests check_e953b6735b21_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鄂州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830253f73ac
原文节选
第十五条（节选）　鼓励和支持志愿服务活动。
鼓励与支持事项
-/
def check_abfb1bdaf2ed_15 : Rule := ⟨.both, "", none, "志愿服务活动"⟩
theorem rule_abfb1bdaf2ed_15 (e : Evidence) (c : Claim) :
    review check_abfb1bdaf2ed_15 e c = .matchesText ↔ applies check_abfb1bdaf2ed_15 e c :=
  matches_iff check_abfb1bdaf2ed_15 e c
example : tests check_abfb1bdaf2ed_15 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鄂州市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df46c325fd5
原文节选
第四十五条（节选）　鼓励和支持社会团体、社会组织和志愿者等开展多种形式的湖泊保护宣传教育活动和志愿者活动。
鼓励与支持事项
-/
def check_2def3514f422_45 : Rule := ⟨.both, "", none, "社会团体、社会组织和志愿者等开展多种形式的湖泊保护宣传教育活动和志愿者活动"⟩
theorem rule_2def3514f422_45 (e : Evidence) (c : Claim) :
    review check_2def3514f422_45 e c = .matchesText ↔ applies check_2def3514f422_45 e c :=
  matches_iff check_2def3514f422_45 e c
example : tests check_2def3514f422_45 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鄂州市现代物流业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5343422f2698
原文节选
第十六条（节选）　鼓励企业融入全球供应链体系。
鼓励事项
-/
def check_f56d63836b01_16 : Rule := ⟨.encourage, "", none, "企业融入全球供应链体系"⟩
theorem rule_f56d63836b01_16 (e : Evidence) (c : Claim) :
    review check_f56d63836b01_16 e c = .matchesText ↔ applies check_f56d63836b01_16 e c :=
  matches_iff check_f56d63836b01_16 e c
example : tests check_f56d63836b01_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鄂州市现代物流业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5343422f2698
原文节选
第二十五条（节选）　支持符合法定条件的物流企业通过发行公司债券、非金融企业债务融资工具等多种方式拓宽融资渠道。
支持事项
-/
def check_f56d63836b01_25 : Rule := ⟨.support, "", none, "符合法定条件的物流企业通过发行公司债券、非金融企业债务融资工具等多种方式拓宽融资渠道"⟩
theorem rule_f56d63836b01_25 (e : Evidence) (c : Claim) :
    review check_f56d63836b01_25 e c = .matchesText ↔ applies check_f56d63836b01_25 e c :=
  matches_iff check_f56d63836b01_25 e c
example : tests check_f56d63836b01_25 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鄂州市餐饮服务业油烟污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08df547be6ae0
原文节选
第十七条（节选）　鼓励餐饮服务业经营者使用节能炉具、无烟炉具。
鼓励事项
-/
def check_641d34ee6e63_17 : Rule := ⟨.encourage, "", none, "餐饮服务业经营者使用节能炉具、无烟炉具"⟩
theorem rule_641d34ee6e63_17 (e : Evidence) (c : Claim) :
    review check_641d34ee6e63_17 e c = .matchesText ↔ applies check_641d34ee6e63_17 e c :=
  matches_iff check_641d34ee6e63_17 e c
example : tests check_641d34ee6e63_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
