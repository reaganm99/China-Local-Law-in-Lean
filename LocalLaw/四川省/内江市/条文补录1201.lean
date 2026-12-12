import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
原文节选
第六十六条（节选）　市人民代表大会及其常务委员会制定的地方性法规公布后，其公告、法规文本以及法规草案的说明、审议结果报告等，应当及时在内江市人民代表大会常务委员会公报、内江人大网以及内江日报上刊载。
及时办理
-/
def check_0ce8f41ab7e1_66 : Rule := ⟨.time, "市人民代表大会及其常务委员会制定的地方性法规公布后，其公告、法规文本以及法规草案的说明、审议结果报告等，", "及时", "在内江市人民代表大会常务委员会公报、内江人大网以及内江日报上刊载"⟩
theorem rule_0ce8f41ab7e1_66 (e : Evidence) :
    review check_0ce8f41ab7e1_66 e = .complete ↔ fulfilled check_0ce8f41ab7e1_66 e :=
  complete_iff check_0ce8f41ab7e1_66 e
example : tests check_0ce8f41ab7e1_66 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内江市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940626334620d9
原文节选
第二十一条（节选）　市场监督管理、商务等部门应当及时受理农贸市场开办者、经营者、消费者以及其他自然人、法人或者非法人组织的投诉、举报，
及时办理
-/
def check_28c996611771_21 : Rule := ⟨.time, "市场监督管理、商务等部门", "及时", "受理农贸市场开办者、经营者、消费者以及其他自然人、法人或者非法人组织的投诉、举报"⟩
theorem rule_28c996611771_21 (e : Evidence) :
    review check_28c996611771_21 e = .complete ↔ fulfilled check_28c996611771_21 e :=
  complete_iff check_28c996611771_21 e
example : tests check_28c996611771_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内江市甜城湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0429757a4551d
原文节选
第八条（节选）　相关部门应当及时受理举报、依法处理。
及时办理
-/
def check_5df02355e17d_8 : Rule := ⟨.time, "相关部门", "及时", "受理举报、依法处理"⟩
theorem rule_5df02355e17d_8 (e : Evidence) :
    review check_5df02355e17d_8 e = .complete ↔ fulfilled check_5df02355e17d_8 e :=
  complete_iff check_5df02355e17d_8 e
example : tests check_5df02355e17d_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内江市石窟石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428e4d130f47
原文节选
第十四条（节选）　市、县（市、区）人民政府应当按照国家规定开展石窟石刻安全检查评估。
依指定依据办理
-/
def check_6023f0a55c06_14 : Rule := ⟨.basis, "市、县（市、区）人民政府", "按照国家规定", "开展石窟石刻安全检查评估"⟩
theorem rule_6023f0a55c06_14 (e : Evidence) :
    review check_6023f0a55c06_14 e = .complete ↔ fulfilled check_6023f0a55c06_14 e :=
  complete_iff check_6023f0a55c06_14 e
example : tests check_6023f0a55c06_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内江市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176929b609e2209
原文节选
第九条（节选）　市、县（市、区）、镇人民政府应当向社会公布投诉和举报电话、电子邮箱、网站等，
社会公开
-/
def check_ba3efecb2ba9_9 : Rule := ⟨.publicNotice, "市、县（市、区）、镇人民政府", "向社会", "公布投诉和举报电话、电子邮箱、网站等"⟩
theorem rule_ba3efecb2ba9_9 (e : Evidence) :
    review check_ba3efecb2ba9_9 e = .complete ↔ fulfilled check_ba3efecb2ba9_9 e :=
  complete_iff check_ba3efecb2ba9_9 e
example : tests check_ba3efecb2ba9_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
