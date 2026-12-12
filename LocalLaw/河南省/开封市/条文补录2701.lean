import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《开封古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb125815347ac
原文节选
第二十七条（节选）　经批准修缮的历史建筑，在高度、体量、风格、材料、色彩等方面应当与原有建筑相协调，
协调关系核对
-/
def check_fdace2a45291_27 : Rule := ⟨"经批准修缮的历史建筑，在高度、体量、风格、材料、色彩等方面", .relation, "与", "原有建筑", "相协调"⟩
theorem rule_fdace2a45291_27 (e : Evidence) :
    review check_fdace2a45291_27 e = .met ↔ fulfilled check_fdace2a45291_27 e :=
  met_iff check_fdace2a45291_27 e
example : tests check_fdace2a45291_27 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《开封古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb125815347ac
原文节选
第三十二条（节选）　对开封古城保护范围内的非物质文化遗产的代表性传承人，市、区人民政府应当通过提供必要的场所、资金等方式，鼓励、支持代表性传承人开展传承活动。
明示途径核对
-/
def check_fdace2a45291_32 : Rule := ⟨"对开封古城保护范围内的非物质文化遗产的代表性传承人，市、区人民政府", .means, "通过", "提供必要的场所、资金等方式", "鼓励、支持代表性传承人开展传承活动"⟩
theorem rule_fdace2a45291_32 (e : Evidence) :
    review check_fdace2a45291_32 e = .met ↔ fulfilled check_fdace2a45291_32 e :=
  met_iff check_fdace2a45291_32 e
example : tests check_fdace2a45291_32 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《开封市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f4455d5d87694
原文节选
第六条（节选）　市、县、区人民政府及其有关部门应当结合实际，充分运用现行法律法规和国家政策，
结合情形核对
-/
def check_d65569935e14_6 : Rule := ⟨"市、县、区人民政府及其有关部门", .circumstance, "结合", "实际", "充分运用现行法律法规和国家政策"⟩
theorem rule_d65569935e14_6 (e : Evidence) :
    review check_d65569935e14_6 e = .met ↔ fulfilled check_d65569935e14_6 e :=
  met_iff check_d65569935e14_6 e
example : tests check_d65569935e14_6 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《开封市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f92d67f76976
原文节选
第十五条（节选）　在文物保护单位的建设控制地带内进行工程建设，其工程的形式、高度、体量、色调应当与文物保护单位的历史风貌和周边环境相协调。
协调关系核对
-/
def check_fa2ed1f8c149_15 : Rule := ⟨"在文物保护单位的建设控制地带内进行工程建设，其工程的形式、高度、体量、色调", .relation, "与", "文物保护单位的历史风貌和周边环境", "相协调"⟩
theorem rule_fa2ed1f8c149_15 (e : Evidence) :
    review check_fa2ed1f8c149_15 e = .met ↔ fulfilled check_fa2ed1f8c149_15 e :=
  met_iff check_fa2ed1f8c149_15 e
example : tests check_fa2ed1f8c149_15 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《开封市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087a4e71dfe
原文节选
第二十条（节选）　贾鲁河流域内经依法批准的建设工程项目，建设单位应当采取有效措施，保护贾鲁河流域内的林木、植被、水体、湿地、地貌，
明示途径核对
-/
def check_f66a9407ccef_20 : Rule := ⟨"贾鲁河流域内经依法批准的建设工程项目，建设单位", .means, "采取", "有效措施", "保护贾鲁河流域内的林木、植被、水体、湿地、地貌"⟩
theorem rule_f66a9407ccef_20 (e : Evidence) :
    review check_f66a9407ccef_20 e = .met ↔ fulfilled check_f66a9407ccef_20 e :=
  met_iff check_f66a9407ccef_20 e
example : tests check_f66a9407ccef_20 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
