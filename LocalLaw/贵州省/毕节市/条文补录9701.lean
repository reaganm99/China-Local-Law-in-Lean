import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《毕节市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818626704f01862ec170802045
原文节选
第六条（节选）　供热专项规划应当由供热行政主管部门会同规划等有关部门依据国土空间规划编制，并与产业规划相衔接，按程序报批后实施。
应为事项正反记录核对
-/
def check_16409ff17925_6 : Rule :=
  ⟨"供热专项规划", .duty, "由供热行政主管部门会同规划等有关部门依据国土空间规划编制，并与产业规划相衔接，按程序报批后实施"⟩
theorem rule_16409ff17925_6 (e : Evidence) :
    (review check_16409ff17925_6 e = present check_16409ff17925_6.mode ↔ eligible check_16409ff17925_6 e ∧
      e.confirms check_16409ff17925_6.conduct = .yes ∧ e.refutes check_16409ff17925_6.conduct = .no) ∧
    (review check_16409ff17925_6 e = absent check_16409ff17925_6.mode ↔ eligible check_16409ff17925_6 e ∧
      e.confirms check_16409ff17925_6.conduct = .no ∧ e.refutes check_16409ff17925_6.conduct = .yes) ∧
    (review check_16409ff17925_6 e = .conflict ↔ eligible check_16409ff17925_6 e ∧
      e.confirms check_16409ff17925_6.conduct = .yes ∧ e.refutes check_16409ff17925_6.conduct = .yes) :=
  outcomes check_16409ff17925_6 e
example : tests check_16409ff17925_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文节选
第五十四条（节选）　地方性法规被修改的，应当由常务委员会发布公告，公布新的法规文本。
应为事项正反记录核对
-/
def check_637dda4ef60e_54 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "由常务委员会发布公告，公布新的法规文本"⟩
theorem rule_637dda4ef60e_54 (e : Evidence) :
    (review check_637dda4ef60e_54 e = present check_637dda4ef60e_54.mode ↔ eligible check_637dda4ef60e_54 e ∧
      e.confirms check_637dda4ef60e_54.conduct = .yes ∧ e.refutes check_637dda4ef60e_54.conduct = .no) ∧
    (review check_637dda4ef60e_54 e = absent check_637dda4ef60e_54.mode ↔ eligible check_637dda4ef60e_54 e ∧
      e.confirms check_637dda4ef60e_54.conduct = .no ∧ e.refutes check_637dda4ef60e_54.conduct = .yes) ∧
    (review check_637dda4ef60e_54 e = .conflict ↔ eligible check_637dda4ef60e_54 e ∧
      e.confirms check_637dda4ef60e_54.conduct = .yes ∧ e.refutes check_637dda4ef60e_54.conduct = .yes) :=
  outcomes check_637dda4ef60e_54 e
example : tests check_637dda4ef60e_54 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《毕节市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d39038bf92686
原文节选
第六条（节选）　城乡规划督察委员会由本级人民代表大会有关专门委员会有关人员、人大代表、政协委员、城乡规划督察员、专家及辖区公众代表组成，城乡规划督察委员会组成人员不得由城乡规划委员会、城乡规划管理委员会组成人员担任。
禁止事项正反记录核对
-/
def check_2022ca70e534_6 : Rule :=
  ⟨"城乡规划督察委员会由本级人民代表大会有关专门委员会有关人员、人大代表、政协委员、城乡规划督察员、专家及辖区公众代表组成，城乡规划督察委员会组成人员", .ban, "由城乡规划委员会、城乡规划管理委员会组成人员担任"⟩
theorem rule_2022ca70e534_6 (e : Evidence) :
    (review check_2022ca70e534_6 e = present check_2022ca70e534_6.mode ↔ eligible check_2022ca70e534_6 e ∧
      e.confirms check_2022ca70e534_6.conduct = .yes ∧ e.refutes check_2022ca70e534_6.conduct = .no) ∧
    (review check_2022ca70e534_6 e = absent check_2022ca70e534_6.mode ↔ eligible check_2022ca70e534_6 e ∧
      e.confirms check_2022ca70e534_6.conduct = .no ∧ e.refutes check_2022ca70e534_6.conduct = .yes) ∧
    (review check_2022ca70e534_6 e = .conflict ↔ eligible check_2022ca70e534_6 e ∧
      e.confirms check_2022ca70e534_6.conduct = .yes ∧ e.refutes check_2022ca70e534_6.conduct = .yes) :=
  outcomes check_2022ca70e534_6 e
example : tests check_2022ca70e534_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《毕节市多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf12d25cf03c4
原文节选
第十六条（节选）　多元化解纠纷工作应当构建以人民调解为基础，人民调解、行政调解、司法调解、仲裁、行政复议、行政裁决等有机衔接、协调联动，各有关单位和组织、个人共同参与的大调解工作网络。
应为事项正反记录核对
-/
def check_8818c79ee13a_16 : Rule :=
  ⟨"多元化解纠纷工作", .duty, "构建以人民调解为基础，人民调解、行政调解、司法调解、仲裁、行政复议、行政裁决等有机衔接、协调联动，各有关单位和组织、个人共同参与的大调解工作网络"⟩
theorem rule_8818c79ee13a_16 (e : Evidence) :
    (review check_8818c79ee13a_16 e = present check_8818c79ee13a_16.mode ↔ eligible check_8818c79ee13a_16 e ∧
      e.confirms check_8818c79ee13a_16.conduct = .yes ∧ e.refutes check_8818c79ee13a_16.conduct = .no) ∧
    (review check_8818c79ee13a_16 e = absent check_8818c79ee13a_16.mode ↔ eligible check_8818c79ee13a_16 e ∧
      e.confirms check_8818c79ee13a_16.conduct = .no ∧ e.refutes check_8818c79ee13a_16.conduct = .yes) ∧
    (review check_8818c79ee13a_16 e = .conflict ↔ eligible check_8818c79ee13a_16 e ∧
      e.confirms check_8818c79ee13a_16.conduct = .yes ∧ e.refutes check_8818c79ee13a_16.conduct = .yes) :=
  outcomes check_8818c79ee13a_16 e
example : tests check_8818c79ee13a_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《毕节市多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf12d25cf03c4
原文节选
第二十九条（节选）　各级人民政府和相关部门，应当为网格员、联户长从事多元化解纠纷工作提供相应的人身安全保障和物质保障。
应为事项正反记录核对
-/
def check_8818c79ee13a_29 : Rule :=
  ⟨"各级人民政府和相关部门，", .duty, "为网格员、联户长从事多元化解纠纷工作提供相应的人身安全保障和物质保障"⟩
theorem rule_8818c79ee13a_29 (e : Evidence) :
    (review check_8818c79ee13a_29 e = present check_8818c79ee13a_29.mode ↔ eligible check_8818c79ee13a_29 e ∧
      e.confirms check_8818c79ee13a_29.conduct = .yes ∧ e.refutes check_8818c79ee13a_29.conduct = .no) ∧
    (review check_8818c79ee13a_29 e = absent check_8818c79ee13a_29.mode ↔ eligible check_8818c79ee13a_29 e ∧
      e.confirms check_8818c79ee13a_29.conduct = .no ∧ e.refutes check_8818c79ee13a_29.conduct = .yes) ∧
    (review check_8818c79ee13a_29 e = .conflict ↔ eligible check_8818c79ee13a_29 e ∧
      e.confirms check_8818c79ee13a_29.conduct = .yes ∧ e.refutes check_8818c79ee13a_29.conduct = .yes) :=
  outcomes check_8818c79ee13a_29 e
example : tests check_8818c79ee13a_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《毕节市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fab36627f3
原文节选
第二十九条（节选）　新建、改建、扩建农村饮水工程，各相关单位应当在选址阶段进行水量、水质、保护区划分方案论证。
应为事项正反记录核对
-/
def check_c65d18a93cf7_29 : Rule :=
  ⟨"新建、改建、扩建农村饮水工程，各相关单位", .duty, "在选址阶段进行水量、水质、保护区划分方案论证"⟩
theorem rule_c65d18a93cf7_29 (e : Evidence) :
    (review check_c65d18a93cf7_29 e = present check_c65d18a93cf7_29.mode ↔ eligible check_c65d18a93cf7_29 e ∧
      e.confirms check_c65d18a93cf7_29.conduct = .yes ∧ e.refutes check_c65d18a93cf7_29.conduct = .no) ∧
    (review check_c65d18a93cf7_29 e = absent check_c65d18a93cf7_29.mode ↔ eligible check_c65d18a93cf7_29 e ∧
      e.confirms check_c65d18a93cf7_29.conduct = .no ∧ e.refutes check_c65d18a93cf7_29.conduct = .yes) ∧
    (review check_c65d18a93cf7_29 e = .conflict ↔ eligible check_c65d18a93cf7_29 e ∧
      e.confirms check_c65d18a93cf7_29.conduct = .yes ∧ e.refutes check_c65d18a93cf7_29.conduct = .yes) :=
  outcomes check_c65d18a93cf7_29 e
example : tests check_c65d18a93cf7_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
