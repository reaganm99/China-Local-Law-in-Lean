import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《三明市东牙溪和薯沙溪水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185786c693324
原文节选
第二十二条（节选）　市、水库水源保护区域所在的县级人民政府及有关部门应当在水库水源保护区域内控制毛竹林经营面积，推行绿色环保的竹笋加工工艺，并在技术创新、设备购买、加工用电以及对竹笋加工产生的废水、废物进行资源化利用等方面，给予政策和资金支持。
应为事项正反记录核对
-/
def check_c728bf1fa98c_22 : Rule :=
  ⟨"市、水库水源保护区域所在的县级人民政府及有关部门", .duty, "在水库水源保护区域内控制毛竹林经营面积，推行绿色环保的竹笋加工工艺，并在技术创新、设备购买、加工用电以及对竹笋加工产生的废水、废物进行资源化利用等方面，给予政策和资金支持"⟩
theorem rule_c728bf1fa98c_22 (e : Evidence) :
    (review check_c728bf1fa98c_22 e = present check_c728bf1fa98c_22.mode ↔ eligible check_c728bf1fa98c_22 e ∧
      e.confirms check_c728bf1fa98c_22.conduct = .yes ∧ e.refutes check_c728bf1fa98c_22.conduct = .no) ∧
    (review check_c728bf1fa98c_22 e = absent check_c728bf1fa98c_22.mode ↔ eligible check_c728bf1fa98c_22 e ∧
      e.confirms check_c728bf1fa98c_22.conduct = .no ∧ e.refutes check_c728bf1fa98c_22.conduct = .yes) ∧
    (review check_c728bf1fa98c_22 e = .conflict ↔ eligible check_c728bf1fa98c_22 e ∧
      e.confirms check_c728bf1fa98c_22.conduct = .yes ∧ e.refutes check_c728bf1fa98c_22.conduct = .yes) :=
  outcomes check_c728bf1fa98c_22 e
example : tests check_c728bf1fa98c_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《三明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd
原文节选
第十五条（节选）　法规草案应当结构严谨、条理清晰，文字规范、准确、简明。
应为事项正反记录核对
-/
def check_098a6b3f1848_15 : Rule :=
  ⟨"法规草案", .duty, "结构严谨、条理清晰，文字规范、准确、简明"⟩
theorem rule_098a6b3f1848_15 (e : Evidence) :
    (review check_098a6b3f1848_15 e = present check_098a6b3f1848_15.mode ↔ eligible check_098a6b3f1848_15 e ∧
      e.confirms check_098a6b3f1848_15.conduct = .yes ∧ e.refutes check_098a6b3f1848_15.conduct = .no) ∧
    (review check_098a6b3f1848_15 e = absent check_098a6b3f1848_15.mode ↔ eligible check_098a6b3f1848_15 e ∧
      e.confirms check_098a6b3f1848_15.conduct = .no ∧ e.refutes check_098a6b3f1848_15.conduct = .yes) ∧
    (review check_098a6b3f1848_15 e = .conflict ↔ eligible check_098a6b3f1848_15 e ∧
      e.confirms check_098a6b3f1848_15.conduct = .yes ∧ e.refutes check_098a6b3f1848_15.conduct = .yes) :=
  outcomes check_098a6b3f1848_15 e
example : tests check_098a6b3f1848_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《三明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd
原文节选
第三十五条（节选）　常务委员会会议审议法规案时，提案人或者常务委员会有关工作机构，可以根据需要对法规草案拟解决的主要问题、确立的主要制度以及重大问题的协商情况等进行解读。
可选事项正反记录核对
-/
def check_098a6b3f1848_35 : Rule :=
  ⟨"常务委员会会议审议法规案时，提案人或者常务委员会有关工作机构，", .choice, "根据需要对法规草案拟解决的主要问题、确立的主要制度以及重大问题的协商情况等进行解读"⟩
theorem rule_098a6b3f1848_35 (e : Evidence) :
    (review check_098a6b3f1848_35 e = present check_098a6b3f1848_35.mode ↔ eligible check_098a6b3f1848_35 e ∧
      e.confirms check_098a6b3f1848_35.conduct = .yes ∧ e.refutes check_098a6b3f1848_35.conduct = .no) ∧
    (review check_098a6b3f1848_35 e = absent check_098a6b3f1848_35.mode ↔ eligible check_098a6b3f1848_35 e ∧
      e.confirms check_098a6b3f1848_35.conduct = .no ∧ e.refutes check_098a6b3f1848_35.conduct = .yes) ∧
    (review check_098a6b3f1848_35 e = .conflict ↔ eligible check_098a6b3f1848_35 e ∧
      e.confirms check_098a6b3f1848_35.conduct = .yes ∧ e.refutes check_098a6b3f1848_35.conduct = .yes) :=
  outcomes check_098a6b3f1848_35 e
example : tests check_098a6b3f1848_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
