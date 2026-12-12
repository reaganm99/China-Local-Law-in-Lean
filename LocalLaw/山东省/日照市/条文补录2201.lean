import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《日照市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f71cc20bf1775
原文节选
第二十四条（节选）　各县（区）人民政府委托专业机构集中运营的学校体育场馆，由运营机构负责管理和维护；
办理管理主体
-/
def check_786d8fad970a_24 : Rule := ⟨"各县（区）人民政府委托专业机构集中运营的学校体育场馆，", "运营机构", .administer, "负责管理和维护", false, false⟩
theorem rule_786d8fad970a_24 (e : Evidence) :
    review check_786d8fad970a_24 e = .missing ↔ gap check_786d8fad970a_24 e :=
  gap_iff check_786d8fad970a_24 e
example : tests check_786d8fad970a_24 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《日照市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f71cc20bf1775
原文节选
第二十六条（节选）　安全使用期内非人为损坏的由接收单位负责通知供应商进行免费维修、更换；
办理管理主体
-/
def check_786d8fad970a_26 : Rule := ⟨"安全使用期内非人为损坏的", "接收单位", .administer, "负责通知供应商进行免费维修、更换", false, false⟩
theorem rule_786d8fad970a_26 (e : Evidence) :
    review check_786d8fad970a_26 e = .missing ↔ gap check_786d8fad970a_26 e :=
  gap_iff check_786d8fad970a_26 e
example : tests check_786d8fad970a_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《日照市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f71cc20bf1775
原文节选
第三十四条（节选）　新建、改建和扩建住宅区，未与居民住宅区主体工程同步设计、同步施工的，由住房城乡建设、自然资源和规划、城市管理、综合行政执法等部门依法处理。
办理管理主体
-/
def check_786d8fad970a_34 : Rule := ⟨"新建、改建和扩建住宅区，未与居民住宅区主体工程同步设计、同步施工的，", "住房城乡建设、自然资源和规划、城市管理、综合行政执法等部门", .administer, "处理", true, false⟩
theorem rule_786d8fad970a_34 (e : Evidence) :
    review check_786d8fad970a_34 e = .missing ↔ gap check_786d8fad970a_34 e :=
  gap_iff check_786d8fad970a_34 e
example : tests check_786d8fad970a_34 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《日照市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177ec980cae0718
原文节选
第七条（节选）　政府投资建设管理的公园通过购买社会服务等方式确定管理单位，非政府投资建设管理的公园由产权单位确定管理单位。
决定审批主体
-/
def check_d3134a3c0314_7 : Rule := ⟨"政府投资建设管理的公园通过购买社会服务等方式确定管理单位，非政府投资建设管理的公园", "产权单位", .decide, "确定管理单位", false, false⟩
theorem rule_d3134a3c0314_7 (e : Evidence) :
    review check_d3134a3c0314_7 e = .missing ↔ gap check_d3134a3c0314_7 e :=
  gap_iff check_d3134a3c0314_7 e
example : tests check_d3134a3c0314_7 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《日照市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177ec980cae0718
原文节选
第四十条（节选）　公园内的水、电、气、暖、通信等管线和其他市政设施由产权单位负责维护，
办理管理主体
-/
def check_d3134a3c0314_40 : Rule := ⟨"公园内的水、电、气、暖、通信等管线和其他市政设施", "产权单位", .administer, "负责维护", false, false⟩
theorem rule_d3134a3c0314_40 (e : Evidence) :
    review check_d3134a3c0314_40 e = .missing ↔ gap check_d3134a3c0314_40 e :=
  gap_iff check_d3134a3c0314_40 e
example : tests check_d3134a3c0314_40 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《日照市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824d7066727
原文节选
第四十四条（节选）　常务委员会工作机构研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_7c2358d84109_44 : Rule := ⟨"常务委员会工作机构研究拟订地方性法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_7c2358d84109_44 (e : Evidence) :
    review check_7c2358d84109_44 e = .missing ↔ gap check_7c2358d84109_44 e :=
  gap_iff check_7c2358d84109_44 e
example : tests check_7c2358d84109_44 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《日照市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240e180d5fea
原文节选
第十三条（节选）　环境空气质量同比改善的县（区），由市人民政府向县（区）人民政府发放补偿资金；
办理管理主体
-/
def check_0246cfbb068a_13 : Rule := ⟨"环境空气质量同比改善的县（区），", "市人民政府向县（区）人民政府", .administer, "发放补偿资金", false, false⟩
theorem rule_0246cfbb068a_13 (e : Evidence) :
    review check_0246cfbb068a_13 e = .missing ↔ gap check_0246cfbb068a_13 e :=
  gap_iff check_0246cfbb068a_13 e
example : tests check_0246cfbb068a_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文节选
第六十七条（节选）　在国家规定的保修期限内，物业由建设单位负责维修。
办理管理主体
-/
def check_72c390d7a7aa_67 : Rule := ⟨"在国家规定的保修期限内，物业", "建设单位", .administer, "负责维修", false, false⟩
theorem rule_72c390d7a7aa_67 (e : Evidence) :
    review check_72c390d7a7aa_67 e = .missing ↔ gap check_72c390d7a7aa_67 e :=
  gap_iff check_72c390d7a7aa_67 e
example : tests check_72c390d7a7aa_67 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《日照市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024103df7691a
原文节选
第十一条（节选）　未实行物业管理的农村集中居住区，由村民委员会负责。
办理管理主体
-/
def check_39147acbc030_11 : Rule := ⟨"未实行物业管理的农村集中居住区，", "村民委员会", .administer, "负责", false, false⟩
theorem rule_39147acbc030_11 (e : Evidence) :
    review check_39147acbc030_11 e = .missing ↔ gap check_39147acbc030_11 e :=
  gap_iff check_39147acbc030_11 e
example : tests check_39147acbc030_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
