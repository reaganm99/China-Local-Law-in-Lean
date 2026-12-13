import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《山东省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017578869bd14a58
原文节选
第十六条（节选）　（二）法律咨询服务，是指通过实体、热线和网络平台等提供的法律问题解答服务；
地方文件明列术语与完整释义
-/
def check_ff516fa19743_16 : Rule :=
  ⟨"法律咨询服务", "通过实体、热线和网络平台等提供的法律问题解答服务"⟩
theorem rule_ff516fa19743_16 (e : Review) :
    assess check_ff516fa19743_16 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_ff516fa19743_16.term = .yes ∧
      ((e.description check_ff516fa19743_16.meaning = .yes ∧ e.usage check_ff516fa19743_16.term = .no) ∨
       (e.description check_ff516fa19743_16.meaning = .no ∧ e.usage check_ff516fa19743_16.term = .yes)) :=
  conflict_iff check_ff516fa19743_16 e
example : tests check_ff516fa19743_16 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《山东省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854b8eccd0d2b
原文节选
第三条（节选）　本条例所称家庭暴力，是指家庭成员之间以殴打、捆绑、残害、限制人身自由以及经常性谩骂、恐吓、侮辱、诽谤、威胁、跟踪、骚扰等方式,利用新媒介或者其他手段实施的身体、精神等侵害行为。
地方文件明列术语与完整释义
-/
def check_056e36bc6b07_3 : Rule :=
  ⟨"家庭暴力", "家庭成员之间以殴打、捆绑、残害、限制人身自由以及经常性谩骂、恐吓、侮辱、诽谤、威胁、跟踪、骚扰等方式,利用新媒介或者其他手段实施的身体、精神等侵害行为"⟩
theorem rule_056e36bc6b07_3 (e : Review) :
    assess check_056e36bc6b07_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_056e36bc6b07_3.term = .yes ∧
      ((e.description check_056e36bc6b07_3.meaning = .yes ∧ e.usage check_056e36bc6b07_3.term = .no) ∨
       (e.description check_056e36bc6b07_3.meaning = .no ∧ e.usage check_056e36bc6b07_3.term = .yes)) :=
  conflict_iff check_056e36bc6b07_3 e
example : tests check_056e36bc6b07_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《山东省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3e94dc97b38
原文节选
第三条（节选）　本条例所称涉案财物价格认定，是指经监察机关、司法机关、行政机关（以下统称价格认定提出机关）提出，由县级以上人民政府价格主管部门所属的价格认定机构对监察、刑事、行政、国家赔偿等案件中所涉及的价格不明或者有争议的有形产品、无形资产和各类有偿服务等，依法进行价格确认的行为。
地方文件明列术语与完整释义
-/
def check_34e1f9b0d3fe_3 : Rule :=
  ⟨"涉案财物价格认定", "经监察机关、司法机关、行政机关（以下统称价格认定提出机关）提出，由县级以上人民政府价格主管部门所属的价格认定机构对监察、刑事、行政、国家赔偿等案件中所涉及的价格不明或者有争议的有形产品、无形资产和各类有偿服务等，依法进行价格确认的行为"⟩
theorem rule_34e1f9b0d3fe_3 (e : Review) :
    assess check_34e1f9b0d3fe_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_34e1f9b0d3fe_3.term = .yes ∧
      ((e.description check_34e1f9b0d3fe_3.meaning = .yes ∧ e.usage check_34e1f9b0d3fe_3.term = .no) ∨
       (e.description check_34e1f9b0d3fe_3.meaning = .no ∧ e.usage check_34e1f9b0d3fe_3.term = .yes)) :=
  conflict_iff check_34e1f9b0d3fe_3 e
example : tests check_34e1f9b0d3fe_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《山东省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889739f4054
原文节选
第二条（节选）　本条例所称遗体捐献，是指自然人生前自愿表示在死亡后，将遗体的全部或者部分捐献给医学科学事业的行为，以及生前未表示捐献意愿的自然人死亡后，由其近亲属将其遗体的全部或者部分捐献给医学科学事业的行为。
地方文件明列术语与完整释义
-/
def check_f5adfa62d31a_2 : Rule :=
  ⟨"遗体捐献", "自然人生前自愿表示在死亡后，将遗体的全部或者部分捐献给医学科学事业的行为，以及生前未表示捐献意愿的自然人死亡后，由其近亲属将其遗体的全部或者部分捐献给医学科学事业的行为"⟩
theorem rule_f5adfa62d31a_2 (e : Review) :
    assess check_f5adfa62d31a_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f5adfa62d31a_2.term = .yes ∧
      ((e.description check_f5adfa62d31a_2.meaning = .yes ∧ e.usage check_f5adfa62d31a_2.term = .no) ∨
       (e.description check_f5adfa62d31a_2.meaning = .no ∧ e.usage check_f5adfa62d31a_2.term = .yes)) :=
  conflict_iff check_f5adfa62d31a_2 e
example : tests check_f5adfa62d31a_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《山东省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3defd9a321b
原文节选
第二十九条（节选）　本条例所称黄河河道工程，是指堤防（含旧堤、旧坝）、险工、涵闸、滚河防护坝、分洪、滞洪、控导（护滩）等工程及其附属设施。
地方文件明列术语与完整释义
-/
def check_538932b88f87_29 : Rule :=
  ⟨"黄河河道工程", "堤防（含旧堤、旧坝）、险工、涵闸、滚河防护坝、分洪、滞洪、控导（护滩）等工程及其附属设施"⟩
theorem rule_538932b88f87_29 (e : Review) :
    assess check_538932b88f87_29 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_538932b88f87_29.term = .yes ∧
      ((e.description check_538932b88f87_29.meaning = .yes ∧ e.usage check_538932b88f87_29.term = .no) ∨
       (e.description check_538932b88f87_29.meaning = .no ∧ e.usage check_538932b88f87_29.term = .yes)) :=
  conflict_iff check_538932b88f87_29 e
example : tests check_538932b88f87_29 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
