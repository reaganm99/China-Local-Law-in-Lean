import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《上饶市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ab58421200d1a
原文节选
第十一条（节选）　未公布为文物保护单位，也未登记为不可移动文物的建筑物、构筑物，具备下列条件之一的，可以认定为历史建筑：（一）建筑样式、结构、材料、施工工艺或者工程技术具有建筑艺术特色或者科学研究价值的；（二）反映本地区历史文化和民俗传统，具有时代特征和地域特色的；（三）在经济社会发展史上具有代表性或者典型性的；（四）与重大历史事件、著名人物或者重要组织机构有关，具有纪念意义的；（五）其他具有历史、文化、科学、艺术价值或者纪念意义的。
列举条件择一核对
-/
def check_1df13cb0f7ea_11 : Rule := ⟨"未公布为文物保护单位，也未登记为不可移动文物的建筑物、构筑物，具备", "下列条件之一的，可以认定为历史建筑",
    "建筑样式、结构、材料、施工工艺或者工程技术具有建筑艺术特色或者科学研究价值的", "反映本地区历史文化和民俗传统，具有时代特征和地域特色的", ["在经济社会发展史上具有代表性或者典型性的", "与重大历史事件、著名人物或者重要组织机构有关，具有纪念意义的", "其他具有历史、文化、科学、艺术价值或者纪念意义的"], some "其他具有历史、文化、科学、艺术价值或者纪念意义的"⟩
theorem rule_1df13cb0f7ea_11 (e : Evidence) :
    review check_1df13cb0f7ea_11 e = .triggered ↔ hit check_1df13cb0f7ea_11 e :=
  hit_iff check_1df13cb0f7ea_11 e
example : tests check_1df13cb0f7ea_11 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
