import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
原文节选
第十条（节选）　常务委员会应当加强对立法工作的组织协调，发挥在地方立法工作中的主导作用。
并列两项任务
-/
def check_51f6c3c38542_10 : Rule := ⟨"常务委员会", "加强对立法工作的组织协调", "发挥在地方立法工作中的主导作用", []⟩
theorem rule_51f6c3c38542_10 (x : Record) :
    review check_51f6c3c38542_10 x = .missing ↔ gap check_51f6c3c38542_10 x :=
  missing_iff check_51f6c3c38542_10 x
example : tests check_51f6c3c38542_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《双鸭山市赫哲族鱼皮技艺保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a006a146d51a2
原文节选
第十五条（节选）　市、县人民政府及其有关部门应当完善赫哲族鱼皮技艺制品销售市场体系，支持利用制作生产、经营展览、文旅文创体验等场所开设销售网点，建立赫哲族鱼皮技艺制品线上官方认证市场和线下规范统一的专业市场，发展具有赫哲族文化特点和地方特色的销售经营服务体系。
并列四项任务
-/
def check_deaf38dfb11d_15 : Rule := ⟨"市、县人民政府及其有关部门", "完善赫哲族鱼皮技艺制品销售市场体系", "支持利用制作生产、经营展览、文旅文创体验等场所开设销售网点", ["建立赫哲族鱼皮技艺制品线上官方认证市场和线下规范统一的专业市场", "发展具有赫哲族文化特点和地方特色的销售经营服务体系"]⟩
theorem rule_deaf38dfb11d_15 (x : Record) :
    review check_deaf38dfb11d_15 x = .missing ↔ gap check_deaf38dfb11d_15 x :=
  missing_iff check_deaf38dfb11d_15 x
example : tests check_deaf38dfb11d_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
