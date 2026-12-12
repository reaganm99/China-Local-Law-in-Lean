import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《陇南市哈达铺红军长征旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187ee96cb2f7a1a
原文节选
第十五条（节选）　在哈达铺红军长征旧址保护范围内的文物保护单位建设控制地带内进行建设工程，建筑物、构筑物的选址、布局、规模、高度、体量、造型、色调等应当与哈达铺红军长征旧址历史风貌及其周边环境相协调。
协调关系核对
-/
def check_df932d460ccb_15 : Rule := ⟨"在哈达铺红军长征旧址保护范围内的文物保护单位建设控制地带内进行建设工程，建筑物、构筑物的选址、布局、规模、高度、体量、造型、色调等", .relation, "与", "哈达铺红军长征旧址历史风貌及其周边环境", "相协调"⟩
theorem rule_df932d460ccb_15 (e : Evidence) :
    review check_df932d460ccb_15 e = .met ↔ fulfilled check_df932d460ccb_15 e :=
  met_iff check_df932d460ccb_15 e
example : tests check_df932d460ccb_15 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陇南市城乡环境卫生综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a065a2612b0ff2
原文节选
第三十四条（节选）　城乡环境卫生综合治理主管部门应当采取明查暗访、异地交叉互评等措施，对城乡环境卫生综合治理工作进行监督检查，
明示途径核对
-/
def check_f6fb202c9c35_34 : Rule := ⟨"城乡环境卫生综合治理主管部门", .means, "采取", "明查暗访、异地交叉互评等措施", "对城乡环境卫生综合治理工作进行监督检查"⟩
theorem rule_f6fb202c9c35_34 (e : Evidence) :
    review check_f6fb202c9c35_34 e = .met ↔ fulfilled check_f6fb202c9c35_34 e :=
  met_iff check_f6fb202c9c35_34 e
example : tests check_f6fb202c9c35_34 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陇南市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd622d7971698
原文节选
第二十条（节选）　政府投资建设的公共停车场应当通过公开招标、特许经营等方式公开公平地确定经营管理单位。
明示途径核对
-/
def check_0eab1c420efe_20 : Rule := ⟨"政府投资建设的公共停车场", .means, "通过", "公开招标、特许经营等方式", "公开公平地确定经营管理单位"⟩
theorem rule_0eab1c420efe_20 (e : Evidence) :
    review check_0eab1c420efe_20 e = .met ↔ fulfilled check_0eab1c420efe_20 e :=
  met_iff check_0eab1c420efe_20 e
example : tests check_0eab1c420efe_20 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
