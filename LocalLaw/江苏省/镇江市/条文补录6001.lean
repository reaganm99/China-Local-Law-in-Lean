import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《镇江市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc10d8e50076f
原文节选
第二十九条（节选）　保护标志与标识的设置应当统一规范，并与传统风貌相协调。
同案两步履行核对
-/
def check_cb9e1d1b3a21_29 : Rule :=
  ⟨"保护标志与标识的设置应当", "统一规范", "并", "与传统风貌相协调", .must⟩
theorem rule_cb9e1d1b3a21_29 (e : Evidence) :
    review check_cb9e1d1b3a21_29 e = .met ↔ complete check_cb9e1d1b3a21_29 e :=
  met_iff check_cb9e1d1b3a21_29 e
example : tests check_cb9e1d1b3a21_29 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《镇江市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084eab63428c7
原文节选
第六条（节选）　机关、团体、企业事业单位和其他组织应当确定档案机构或者档案工作人员负责管理本单位的档案，并对所属单位的档案工作实行监督和指导。
同案两步履行核对
-/
def check_4b1b80d56c97_6 : Rule :=
  ⟨"机关、团体、企业事业单位和其他组织应当", "确定档案机构或者档案工作人员负责管理本单位的档案", "并", "对所属单位的档案工作实行监督和指导", .must⟩
theorem rule_4b1b80d56c97_6 (e : Evidence) :
    review check_4b1b80d56c97_6 e = .met ↔ complete check_4b1b80d56c97_6 e :=
  met_iff check_4b1b80d56c97_6 e
example : tests check_4b1b80d56c97_6 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《镇江市长江岸线资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f0bc032954
原文节选
第八条（节选）　编制市长江岸线保护规划应当依据国家和省有关长江岸线保护规划、市国民经济和社会发展规划，并与国土空间规划相衔接。
同案两步履行核对
-/
def check_6e25e1714a0c_8 : Rule :=
  ⟨"编制市长江岸线保护规划应当", "依据国家和省有关长江岸线保护规划、市国民经济和社会发展规划", "并", "与国土空间规划相衔接", .must⟩
theorem rule_6e25e1714a0c_8 (e : Evidence) :
    review check_6e25e1714a0c_8 e = .met ↔ complete check_6e25e1714a0c_8 e :=
  met_iff check_6e25e1714a0c_8 e
example : tests check_6e25e1714a0c_8 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
