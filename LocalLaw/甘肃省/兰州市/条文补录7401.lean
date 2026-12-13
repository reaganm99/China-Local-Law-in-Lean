import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第五十六条（节选）　按照保护传统格局、整体风貌和文化内涵的要求，优化城市形态，
明列依据与办理记录核对
-/
def check_63e4f5ba690c_56 : Rule :=
  ⟨"", .record, .requirement, "按照保护传统格局、整体风貌和文化内涵的要求", "优化城市形态"⟩
theorem rule_63e4f5ba690c_56 (e : Evidence) :
    review check_63e4f5ba690c_56 e = .matched ↔ confirmed check_63e4f5ba690c_56 e :=
  matched_iff check_63e4f5ba690c_56 e
example : tests check_63e4f5ba690c_56 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文节选
第三十二条（节选）　巡游车运价按照有关规定实行政府定价或者政府指导价。
明列依据与办理记录核对
-/
def check_b5f79c8eeb78_32 : Rule :=
  ⟨"巡游车运价", .record, .rule, "按照有关规定", "实行政府定价或者政府指导价"⟩
theorem rule_b5f79c8eeb78_32 (e : Evidence) :
    review check_b5f79c8eeb78_32 e = .matched ↔ confirmed check_b5f79c8eeb78_32 e :=
  matched_iff check_b5f79c8eeb78_32 e
example : tests check_b5f79c8eeb78_32 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《兰州市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017456b29ba010bf
原文节选
第十条（节选）　市、县（区）人民政府和有关部门对在气象灾害防御工作中做出突出贡献的组织和个人，按照国家和省、市有关规定给予表彰和奖励。
明列依据与办理记录核对
-/
def check_dd3e8bf2a08b_10 : Rule :=
  ⟨"市、县（区）人民政府和有关部门对在气象灾害防御工作中做出突出贡献的组织和个人，", .record, .rule, "按照国家和省、市有关规定", "给予表彰和奖励"⟩
theorem rule_dd3e8bf2a08b_10 (e : Evidence) :
    review check_dd3e8bf2a08b_10 e = .matched ↔ confirmed check_dd3e8bf2a08b_10 e :=
  matched_iff check_dd3e8bf2a08b_10 e
example : tests check_dd3e8bf2a08b_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《兰州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190bfd4d5f1340c
原文节选
第六条（节选）　市、县（区）总河长、各级河湖长的设立和调整，按照国家和省、市有关规定执行。
明列依据与办理记录核对
-/
def check_f772148ff8c2_6 : Rule :=
  ⟨"市、县（区）总河长、各级河湖长的设立和调整，", .record, .rule, "按照国家和省、市有关规定", "执行"⟩
theorem rule_f772148ff8c2_6 (e : Evidence) :
    review check_f772148ff8c2_6 e = .matched ↔ confirmed check_f772148ff8c2_6 e :=
  matched_iff check_f772148ff8c2_6 e
example : tests check_f772148ff8c2_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《兰州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190bfd4d5f1340c
原文节选
第七条（节选）　河湖长制责任单位按照职责分工，协同推进河道管理保护工作。
明列依据与办理记录核对
-/
def check_f772148ff8c2_7 : Rule :=
  ⟨"河湖长制责任单位", .record, .division, "按照职责分工", "协同推进河道管理保护工作"⟩
theorem rule_f772148ff8c2_7 (e : Evidence) :
    review check_f772148ff8c2_7 e = .matched ↔ confirmed check_f772148ff8c2_7 e :=
  matched_iff check_f772148ff8c2_7 e
example : tests check_f772148ff8c2_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《兰州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4ee7702145e
原文节选
第二十五条（节选）　市人民政府根据科学技术发展和自主创新的需要，统筹引导本市科学技术研究开发与服务机构的布局、设置、调整。
实际情况和需要核对
-/
def check_7e245bdd920b_25 : Rule :=
  ⟨"市人民政府", .record, .need, "根据科学技术发展和自主创新的需要", "统筹引导本市科学技术研究开发与服务机构的布局、设置、调整"⟩
theorem rule_7e245bdd920b_25 (e : Evidence) :
    review check_7e245bdd920b_25 e = .matched ↔ confirmed check_7e245bdd920b_25 e :=
  matched_iff check_7e245bdd920b_25 e
example : tests check_7e245bdd920b_25 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文节选
第六十六条（节选）　轨道交通运营单位是指根据轨道交通运营服务规范和本条例的规定，承担轨道交通运营管理的具体工作、行使特定范围内一定公共事务管理职权、接受市交通运输行政主管部门管理的专门负责轨道交通运营管理的企业。
明列依据与办理记录核对
-/
def check_2472ad7ec116_66 : Rule :=
  ⟨"轨道交通运营单位是指", .record, .rule, "根据轨道交通运营服务规范和本条例的规定", "承担轨道交通运营管理的具体工作、行使特定范围内一定公共事务管理职权、接受市交通运输行政主管部门管理的专门负责轨道交通运营管理的企业"⟩
theorem rule_2472ad7ec116_66 (e : Evidence) :
    review check_2472ad7ec116_66 e = .matched ↔ confirmed check_2472ad7ec116_66 e :=
  matched_iff check_2472ad7ec116_66 e
example : tests check_2472ad7ec116_66 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
