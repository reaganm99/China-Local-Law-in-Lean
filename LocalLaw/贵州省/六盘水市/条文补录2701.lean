import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《六盘水市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e315d4b676ba7
原文节选
第十二条（节选）　老城区应当结合旧城改造、棚户区改造、道路改造以及河道治理、地下空间开发等要求，统筹规划管廊建设。
结合情形核对
-/
def check_370a73ff2613_12 : Rule := ⟨"老城区", .circumstance, "结合", "旧城改造、棚户区改造、道路改造以及河道治理、地下空间开发等要求", "统筹规划管廊建设"⟩
theorem rule_370a73ff2613_12 (e : Evidence) :
    review check_370a73ff2613_12 e = .met ↔ fulfilled check_370a73ff2613_12 e :=
  met_iff check_370a73ff2613_12 e
example : tests check_370a73ff2613_12 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《六盘水市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06612ff3d14bc
原文节选
第二十二条（节选）　旅游、住宿等行业应当按照国家规定，不主动提供一次性用品。
遵照依据核对
-/
def check_df16c6745c49_22 : Rule := ⟨"旅游、住宿等行业", .source, "按照", "国家规定", "不主动提供一次性用品"⟩
theorem rule_df16c6745c49_22 (e : Evidence) :
    review check_df16c6745c49_22 e = .met ↔ fulfilled check_df16c6745c49_22 e :=
  met_iff check_df16c6745c49_22 e
example : tests check_df16c6745c49_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《六盘水市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06613adbe6d67
原文节选
第十三条（节选）　储油储气库、加油加气站和油罐车、气罐车等，应当按照国家有关规定安装油气回收装置并保持正常使用。
遵照依据核对
-/
def check_1967c8443af3_13 : Rule := ⟨"储油储气库、加油加气站和油罐车、气罐车等，", .source, "按照", "国家有关规定", "安装油气回收装置并保持正常使用"⟩
theorem rule_1967c8443af3_13 (e : Evidence) :
    review check_1967c8443af3_13 e = .met ↔ fulfilled check_1967c8443af3_13 e :=
  met_iff check_1967c8443af3_13 e
example : tests check_1967c8443af3_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《六盘水市村寨规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01908089b60e7093
原文节选
第九条（节选）　居民点建设规划应当依据村域规划，对农村建房及农房建设风貌等进行指引，
遵照依据核对
-/
def check_772b33a82ed0_9 : Rule := ⟨"居民点建设规划", .source, "依据", "村域规划", "对农村建房及农房建设风貌等进行指引"⟩
theorem rule_772b33a82ed0_9 (e : Evidence) :
    review check_772b33a82ed0_9 e = .met ↔ fulfilled check_772b33a82ed0_9 e :=
  met_iff check_772b33a82ed0_9 e
example : tests check_772b33a82ed0_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《六盘水市村寨规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01908089b60e7093
原文节选
第十条（节选）　村寨规划应当与村土地利用总体规划等相衔接。
衔接关系核对
-/
def check_772b33a82ed0_10 : Rule := ⟨"村寨规划", .relation, "与", "村土地利用总体规划等", "相衔接"⟩
theorem rule_772b33a82ed0_10 (e : Evidence) :
    review check_772b33a82ed0_10 e = .met ↔ fulfilled check_772b33a82ed0_10 e :=
  met_iff check_772b33a82ed0_10 e
example : tests check_772b33a82ed0_10 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《六盘水市水城河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06610b31823e5
原文节选
第五条（节选）　流域规划应当与国民经济和社会发展规划、土地利用总体规划、城镇总体规划、环境保护规划、水污染防治规划、林地保护利用规划等相协调。
协调关系核对
-/
def check_39885dfe01e3_5 : Rule := ⟨"流域规划", .relation, "与", "国民经济和社会发展规划、土地利用总体规划、城镇总体规划、环境保护规划、水污染防治规划、林地保护利用规划等", "相协调"⟩
theorem rule_39885dfe01e3_5 (e : Evidence) :
    review check_39885dfe01e3_5 e = .met ↔ fulfilled check_39885dfe01e3_5 e :=
  met_iff check_39885dfe01e3_5 e
example : tests check_39885dfe01e3_5 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
