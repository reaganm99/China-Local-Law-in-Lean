import LocalLaw.Numeric
import LocalLaw.Calendar

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《甘肃省甘南藏族自治州地方立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c41e4aa3436a3
原文
第四十七条　报经省人大常委会批准后的自治条例、单行条例和地方性法规，由自治州人民代表大会常务委员会发布公告予以公布。并在公布后的十五日内向省人大常委会报送该法规的备案报告并附公告、法规文本、法规说明和有关决定等材料。自治条例、单行条例报送备案材料时，应当说明对法律、行政法规、地方性法规作出变通的情况。
公告应当载明法规的通过机关、批准机关及通过、批准、公布施行的日期。
自治条例、单行条例和地方性法规标题的题注应当载明制定机关和通过日期、批准机关和日期、公布施行机关和日期等。经过修改的应当依次载明修改机关和日期、批准机关和日期、公布施行机关和日期等。
自治条例、单行条例和地方性法规公布后，应当及时在甘南州人大常委会公报和甘南人大网以及《甘南日报》、《甘南人大》等媒体上刊登。
在甘南州人大常委会公报上刊登的自治条例、单行条例和地方性法规为标准文本。
公布实施的自治条例、单行条例和地方性法规，应当由实施单位印制藏、汉两种文字的单行本。根据需要，可以举行发行发布仪式和宣传活动。
日数余量 · 「十五日内」
-/
def check_e170ceb835b4_47 := remaining .day 15
theorem rule_e170ceb835b4_47 (used : Nat) :
    (∃ r : Int, check_e170ceb835b4_47 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e170ceb835b4_47 .day 14, check_e170ceb835b4_47 .day 15, check_e170ceb835b4_47 .day 16, check_e170ceb835b4_47 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省甘南藏族自治州地方立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c41e4aa3436a3
原文
第五十二条　自治条例、单行条例和地方性法规解释草案经常务委员会会议审议后，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规解释草案表决稿，由常务委员会全体组成人员的过半数通过。
自治条例、单行条例和地方性法规解释通过后三十日内，由常务委员会发布公告予以公布，报省人大常委会备案。
对自治州人民代表大会制定的自治条例、单行条例和地方性法规的解释，应当向下一次自治州人民代表大会会议备案。
日数余量 · 「三十日内」
-/
def check_e170ceb835b4_52 := remaining .day 30
theorem rule_e170ceb835b4_52 (used : Nat) :
    (∃ r : Int, check_e170ceb835b4_52 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e170ceb835b4_52 .day 29, check_e170ceb835b4_52 .day 30, check_e170ceb835b4_52 .day 31, check_e170ceb835b4_52 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Supplement
