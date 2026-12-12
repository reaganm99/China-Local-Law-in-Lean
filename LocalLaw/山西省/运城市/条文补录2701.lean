import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《运城市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f62138141099e
原文节选
第十六条（节选）　从事建筑、装修装饰活动的单位和个人应当采取措施，减少建筑垃圾的产生。
明示途径核对
-/
def check_0896c1ab7523_16 : Rule := ⟨"从事建筑、装修装饰活动的单位和个人", .means, "采取", "措施", "减少建筑垃圾的产生"⟩
theorem rule_0896c1ab7523_16 (e : Evidence) :
    review check_0896c1ab7523_16 e = .met ↔ fulfilled check_0896c1ab7523_16 e :=
  met_iff check_0896c1ab7523_16 e
example : tests check_0896c1ab7523_16 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《运城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017180bbec2656b2
原文节选
第十条（节选）　对不经过排气筒集中排放的大气污染物，排污单位应当采取密闭、封闭、集中收集、吸附、分解等处理措施，严格控制生产过程以及内部物料堆存、传输、装卸等环节产生的粉尘和气态污染物的排放。
明示途径核对
-/
def check_d04c33921bfa_10 : Rule := ⟨"对不经过排气筒集中排放的大气污染物，排污单位", .means, "采取", "密闭、封闭、集中收集、吸附、分解等处理措施", "严格控制生产过程以及内部物料堆存、传输、装卸等环节产生的粉尘和气态污染物的排放"⟩
theorem rule_d04c33921bfa_10 (e : Evidence) :
    review check_d04c33921bfa_10 e = .met ↔ fulfilled check_d04c33921bfa_10 e :=
  met_iff check_d04c33921bfa_10 e
example : tests check_d04c33921bfa_10 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《运城市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f621893413e22
原文节选
第六条（节选）　市、县（市、区）人民政府应当根据国土空间规划和城市综合交通体系规划，区分功能要求，
遵照依据核对
-/
def check_91f42dcfaf89_6 : Rule := ⟨"市、县（市、区）人民政府", .source, "根据", "国土空间规划和城市综合交通体系规划", "区分功能要求"⟩
theorem rule_91f42dcfaf89_6 (e : Evidence) :
    review check_91f42dcfaf89_6 e = .met ↔ fulfilled check_91f42dcfaf89_6 e :=
  met_iff check_91f42dcfaf89_6 e
example : tests check_91f42dcfaf89_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《运城市涑水河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbf9a1fd6e10
原文节选
第十六条（节选）　市人民政府和流域内县（市、区）人民政府林业行政主管部门应当采取科学造林、退耕还林、封山育林等措施，提高植被覆盖率，
明示途径核对
-/
def check_9e1b5bf1216a_16 : Rule := ⟨"市人民政府和流域内县（市、区）人民政府林业行政主管部门", .means, "采取", "科学造林、退耕还林、封山育林等措施", "提高植被覆盖率"⟩
theorem rule_9e1b5bf1216a_16 (e : Evidence) :
    review check_9e1b5bf1216a_16 e = .met ↔ fulfilled check_9e1b5bf1216a_16 e :=
  met_iff check_9e1b5bf1216a_16 e
example : tests check_9e1b5bf1216a_16 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《运城市涑水河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbf9a1fd6e10
原文节选
第二十四条（节选）　涑水河流域内的旅游资源开发利用应当与当地生态环境保护相协调。
协调关系核对
-/
def check_9e1b5bf1216a_24 : Rule := ⟨"涑水河流域内的旅游资源开发利用", .relation, "与", "当地生态环境保护", "相协调"⟩
theorem rule_9e1b5bf1216a_24 (e : Evidence) :
    review check_9e1b5bf1216a_24 e = .met ↔ fulfilled check_9e1b5bf1216a_24 e :=
  met_iff check_9e1b5bf1216a_24 e
example : tests check_9e1b5bf1216a_24 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
