import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《南阳市中医药产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a806486980b32
原文节选
第二十四条（节选）　艾草生产经营主体应当依法按照有关规定和标准生产经营艾制品，确保艾草产品质量。
应为事项正反记录核对
-/
def check_2c20fe55a4cf_24 : Rule :=
  ⟨"艾草生产经营主体", .duty, "依法按照有关规定和标准生产经营艾制品，确保艾草产品质量"⟩
theorem rule_2c20fe55a4cf_24 (e : Evidence) :
    (review check_2c20fe55a4cf_24 e = present check_2c20fe55a4cf_24.mode ↔ eligible check_2c20fe55a4cf_24 e ∧
      e.confirms check_2c20fe55a4cf_24.conduct = .yes ∧ e.refutes check_2c20fe55a4cf_24.conduct = .no) ∧
    (review check_2c20fe55a4cf_24 e = absent check_2c20fe55a4cf_24.mode ↔ eligible check_2c20fe55a4cf_24 e ∧
      e.confirms check_2c20fe55a4cf_24.conduct = .no ∧ e.refutes check_2c20fe55a4cf_24.conduct = .yes) ∧
    (review check_2c20fe55a4cf_24 e = .conflict ↔ eligible check_2c20fe55a4cf_24 e ∧
      e.confirms check_2c20fe55a4cf_24.conduct = .yes ∧ e.refutes check_2c20fe55a4cf_24.conduct = .yes) :=
  outcomes check_2c20fe55a4cf_24 e
example : tests check_2c20fe55a4cf_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183836ac8f859d9
原文节选
第十四条（节选）　发展改革、工业和信息化、人力资源社会保障、自然资源和规划、税务等部门应当依托门户网站、在线服务平台、政务服务机构等，依法公开涉及市场主体的规划、产业、税费、融资、奖励、补贴、创业、创新、人才、市场等相关政策，确保市场主体能够及时准确了解掌握相关信息，保障符合条件的市场主体依法及时享受相关惠企政策。
应为事项正反记录核对
-/
def check_17ce3eecf48b_14 : Rule :=
  ⟨"发展改革、工业和信息化、人力资源社会保障、自然资源和规划、税务等部门", .duty, "依托门户网站、在线服务平台、政务服务机构等，依法公开涉及市场主体的规划、产业、税费、融资、奖励、补贴、创业、创新、人才、市场等相关政策，确保市场主体能够及时准确了解掌握相关信息，保障符合条件的市场主体依法及时享受相关惠企政策"⟩
theorem rule_17ce3eecf48b_14 (e : Evidence) :
    (review check_17ce3eecf48b_14 e = present check_17ce3eecf48b_14.mode ↔ eligible check_17ce3eecf48b_14 e ∧
      e.confirms check_17ce3eecf48b_14.conduct = .yes ∧ e.refutes check_17ce3eecf48b_14.conduct = .no) ∧
    (review check_17ce3eecf48b_14 e = absent check_17ce3eecf48b_14.mode ↔ eligible check_17ce3eecf48b_14 e ∧
      e.confirms check_17ce3eecf48b_14.conduct = .no ∧ e.refutes check_17ce3eecf48b_14.conduct = .yes) ∧
    (review check_17ce3eecf48b_14 e = .conflict ↔ eligible check_17ce3eecf48b_14 e ∧
      e.confirms check_17ce3eecf48b_14.conduct = .yes ∧ e.refutes check_17ce3eecf48b_14.conduct = .yes) :=
  outcomes check_17ce3eecf48b_14 e
example : tests check_17ce3eecf48b_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183836ac8f859d9
原文节选
第二十七条（节选）　政务服务机构、公用企事业单位应当优化服务方式，为特殊群体提供便捷服务。
应为事项正反记录核对
-/
def check_17ce3eecf48b_27 : Rule :=
  ⟨"政务服务机构、公用企事业单位", .duty, "优化服务方式，为特殊群体提供便捷服务"⟩
theorem rule_17ce3eecf48b_27 (e : Evidence) :
    (review check_17ce3eecf48b_27 e = present check_17ce3eecf48b_27.mode ↔ eligible check_17ce3eecf48b_27 e ∧
      e.confirms check_17ce3eecf48b_27.conduct = .yes ∧ e.refutes check_17ce3eecf48b_27.conduct = .no) ∧
    (review check_17ce3eecf48b_27 e = absent check_17ce3eecf48b_27.mode ↔ eligible check_17ce3eecf48b_27 e ∧
      e.confirms check_17ce3eecf48b_27.conduct = .no ∧ e.refutes check_17ce3eecf48b_27.conduct = .yes) ∧
    (review check_17ce3eecf48b_27 e = .conflict ↔ eligible check_17ce3eecf48b_27 e ∧
      e.confirms check_17ce3eecf48b_27.conduct = .yes ∧ e.refutes check_17ce3eecf48b_27.conduct = .yes) :=
  outcomes check_17ce3eecf48b_27 e
example : tests check_17ce3eecf48b_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808f4e121198
原文节选
第三十三条（节选）　道路维修、给排水工程、园林植物修剪、供电线路维护等作业产生的废弃物，作业单位应当清理干净、恢复原状。
应为事项正反记录核对
-/
def check_3e99cd823179_33 : Rule :=
  ⟨"道路维修、给排水工程、园林植物修剪、供电线路维护等作业产生的废弃物，作业单位", .duty, "清理干净、恢复原状"⟩
theorem rule_3e99cd823179_33 (e : Evidence) :
    (review check_3e99cd823179_33 e = present check_3e99cd823179_33.mode ↔ eligible check_3e99cd823179_33 e ∧
      e.confirms check_3e99cd823179_33.conduct = .yes ∧ e.refutes check_3e99cd823179_33.conduct = .no) ∧
    (review check_3e99cd823179_33 e = absent check_3e99cd823179_33.mode ↔ eligible check_3e99cd823179_33 e ∧
      e.confirms check_3e99cd823179_33.conduct = .no ∧ e.refutes check_3e99cd823179_33.conduct = .yes) ∧
    (review check_3e99cd823179_33 e = .conflict ↔ eligible check_3e99cd823179_33 e ∧
      e.confirms check_3e99cd823179_33.conduct = .yes ∧ e.refutes check_3e99cd823179_33.conduct = .yes) :=
  outcomes check_3e99cd823179_33 e
example : tests check_3e99cd823179_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808fb2f311a0
原文节选
第十九条（节选）　室外停车场具备条件的，应当配植庇荫乔木，铺设植草地坪，建设绿荫停车场。
应为事项正反记录核对
-/
def check_2aa627e0ad32_19 : Rule :=
  ⟨"室外停车场具备条件的，", .duty, "配植庇荫乔木，铺设植草地坪，建设绿荫停车场"⟩
theorem rule_2aa627e0ad32_19 (e : Evidence) :
    (review check_2aa627e0ad32_19 e = present check_2aa627e0ad32_19.mode ↔ eligible check_2aa627e0ad32_19 e ∧
      e.confirms check_2aa627e0ad32_19.conduct = .yes ∧ e.refutes check_2aa627e0ad32_19.conduct = .no) ∧
    (review check_2aa627e0ad32_19 e = absent check_2aa627e0ad32_19.mode ↔ eligible check_2aa627e0ad32_19 e ∧
      e.confirms check_2aa627e0ad32_19.conduct = .no ∧ e.refutes check_2aa627e0ad32_19.conduct = .yes) ∧
    (review check_2aa627e0ad32_19 e = .conflict ↔ eligible check_2aa627e0ad32_19 e ∧
      e.confirms check_2aa627e0ad32_19.conduct = .yes ∧ e.refutes check_2aa627e0ad32_19.conduct = .yes) :=
  outcomes check_2aa627e0ad32_19 e
example : tests check_2aa627e0ad32_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808fb2f311a0
原文节选
第二十五条（节选）　任何单位和个人不得占用或者改变永久性绿地的用途。
禁止事项正反记录核对
-/
def check_2aa627e0ad32_25 : Rule :=
  ⟨"任何单位和个人", .ban, "占用或者改变永久性绿地的用途"⟩
theorem rule_2aa627e0ad32_25 (e : Evidence) :
    (review check_2aa627e0ad32_25 e = present check_2aa627e0ad32_25.mode ↔ eligible check_2aa627e0ad32_25 e ∧
      e.confirms check_2aa627e0ad32_25.conduct = .yes ∧ e.refutes check_2aa627e0ad32_25.conduct = .no) ∧
    (review check_2aa627e0ad32_25 e = absent check_2aa627e0ad32_25.mode ↔ eligible check_2aa627e0ad32_25 e ∧
      e.confirms check_2aa627e0ad32_25.conduct = .no ∧ e.refutes check_2aa627e0ad32_25.conduct = .yes) ∧
    (review check_2aa627e0ad32_25 e = .conflict ↔ eligible check_2aa627e0ad32_25 e ∧
      e.confirms check_2aa627e0ad32_25.conduct = .yes ∧ e.refutes check_2aa627e0ad32_25.conduct = .yes) :=
  outcomes check_2aa627e0ad32_25 e
example : tests check_2aa627e0ad32_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0808ede5a1e52
原文节选
第三条（节选）　大气污染防治应当以改善大气环境质量为目标，坚持精准治污、科学治污、依法治污的方针，坚持统筹规划、源头防控、分类管理、社会共治。
应为事项正反记录核对
-/
def check_3c1549533e0f_3 : Rule :=
  ⟨"大气污染防治", .duty, "以改善大气环境质量为目标，坚持精准治污、科学治污、依法治污的方针，坚持统筹规划、源头防控、分类管理、社会共治"⟩
theorem rule_3c1549533e0f_3 (e : Evidence) :
    (review check_3c1549533e0f_3 e = present check_3c1549533e0f_3.mode ↔ eligible check_3c1549533e0f_3 e ∧
      e.confirms check_3c1549533e0f_3.conduct = .yes ∧ e.refutes check_3c1549533e0f_3.conduct = .no) ∧
    (review check_3c1549533e0f_3 e = absent check_3c1549533e0f_3.mode ↔ eligible check_3c1549533e0f_3 e ∧
      e.confirms check_3c1549533e0f_3.conduct = .no ∧ e.refutes check_3c1549533e0f_3.conduct = .yes) ∧
    (review check_3c1549533e0f_3 e = .conflict ↔ eligible check_3c1549533e0f_3 e ∧
      e.confirms check_3c1549533e0f_3.conduct = .yes ∧ e.refutes check_3c1549533e0f_3.conduct = .yes) :=
  outcomes check_3c1549533e0f_3 e
example : tests check_3c1549533e0f_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0808ede5a1e52
原文节选
第十一条（节选）　实施检查的部门、机构及其工作人员应当为被检查者保守商业秘密、个人隐私和个人信息。
应为事项正反记录核对
-/
def check_3c1549533e0f_11 : Rule :=
  ⟨"实施检查的部门、机构及其工作人员", .duty, "为被检查者保守商业秘密、个人隐私和个人信息"⟩
theorem rule_3c1549533e0f_11 (e : Evidence) :
    (review check_3c1549533e0f_11 e = present check_3c1549533e0f_11.mode ↔ eligible check_3c1549533e0f_11 e ∧
      e.confirms check_3c1549533e0f_11.conduct = .yes ∧ e.refutes check_3c1549533e0f_11.conduct = .no) ∧
    (review check_3c1549533e0f_11 e = absent check_3c1549533e0f_11.mode ↔ eligible check_3c1549533e0f_11 e ∧
      e.confirms check_3c1549533e0f_11.conduct = .no ∧ e.refutes check_3c1549533e0f_11.conduct = .yes) ∧
    (review check_3c1549533e0f_11 e = .conflict ↔ eligible check_3c1549533e0f_11 e ∧
      e.confirms check_3c1549533e0f_11.conduct = .yes ∧ e.refutes check_3c1549533e0f_11.conduct = .yes) :=
  outcomes check_3c1549533e0f_11 e
example : tests check_3c1549533e0f_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
