import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《玉林市九洲江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638abaf1f54c78
原文节选
第九条（节选）　市、县人民政府应当根据九洲江流域水质保护的实际，组织环境保护、水利、水产畜牧兽医、发展改革、工信、公安、国土资源、住房城乡建设、交通运输、安监、农业、林业、卫生计生、食品药品监督、旅游、工商、供水、供电、海事等部门联合执法，
根据实际情况办理
-/
def check_5958eb69a7e1_9 : Rule := ⟨"市、县人民政府", .circumstance, "根据九洲江流域水质保护的实际", "组织环境保护、水利、水产畜牧兽医、发展改革、工信、公安、国土资源、住房城乡建设、交通运输、安监、农业、林业、卫生计生、食品药品监督、旅游、工商、供水、供电、海事等部门联合执法"⟩
theorem rule_5958eb69a7e1_9 (e : Evidence) :
    review check_5958eb69a7e1_9 e = .missing ↔ gap check_5958eb69a7e1_9 e :=
  gap_iff check_5958eb69a7e1_9 e
example : tests check_5958eb69a7e1_9 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《玉林市九洲江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638abaf1f54c78
原文节选
第十九条（节选）　市、县、乡镇人民政府应当根据当地农业资源和农业环境状况，调整优化流域农业产业结构，
根据实际情况办理
-/
def check_5958eb69a7e1_19 : Rule := ⟨"市、县、乡镇人民政府", .circumstance, "根据当地农业资源和农业环境状况", "调整优化流域农业产业结构"⟩
theorem rule_5958eb69a7e1_19 (e : Evidence) :
    review check_5958eb69a7e1_19 e = .missing ↔ gap check_5958eb69a7e1_19 e :=
  gap_iff check_5958eb69a7e1_19 e
example : tests check_5958eb69a7e1_19 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《玉林市南流江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6e33aeb4d9c
原文节选
第二十条（节选）　市、县（市、区）人民政府应当根据南流江流域水生态环境功能需要，组织开展南流江流域干流、支流、湖泊、水库、渠道的保护与修复，
根据实际情况办理
-/
def check_1a77aa2fed82_20 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "根据南流江流域水生态环境功能需要", "组织开展南流江流域干流、支流、湖泊、水库、渠道的保护与修复"⟩
theorem rule_1a77aa2fed82_20 (e : Evidence) :
    review check_1a77aa2fed82_20 e = .missing ↔ gap check_1a77aa2fed82_20 e :=
  gap_iff check_1a77aa2fed82_20 e
example : tests check_1a77aa2fed82_20 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《玉林市秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a9007d944d8
原文节选
第八条（节选）　市、县（市、区）人民政府应当根据法律、法规和自治区的有关规定，划定本行政区域的秸秆禁烧区并公告。
依明示要求办理
-/
def check_3d3bfb6d609e_8 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "根据法律、法规和自治区的有关规定", "划定本行政区域的秸秆禁烧区并公告"⟩
theorem rule_3d3bfb6d609e_8 (e : Evidence) :
    review check_3d3bfb6d609e_8 e = .missing ↔ gap check_3d3bfb6d609e_8 e :=
  gap_iff check_3d3bfb6d609e_8 e
example : tests check_3d3bfb6d609e_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
