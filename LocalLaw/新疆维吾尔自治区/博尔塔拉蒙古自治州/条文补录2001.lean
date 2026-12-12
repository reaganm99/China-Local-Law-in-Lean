import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952
原文节选
第三条（节选）　自治州人民代表大会及其常务委员会立法应当遵循以下指导思想和原则：（一）坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，完整准确全面贯彻新时代党的治疆方略，聚焦社会稳定和长治久安总目标，为推进中国式现代化博州实践提供法治保障；（二）坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，引领、推动高质量发展；（三）符合宪法的规定、原则和精神，依照法定的权限和程序，从国家整体利益出发，维护社会主义法制的统一、尊严、权威；（四）坚持以人民为中心，坚持和发展全过程人民民主，尊重和保障人权，保障和促进社会公平正义。
清单义务适用
-/
def check_1d541eeecafa_3 : Rule := ⟨.duty, "自治州人民代表大会及其常务委员会立法应当遵循以下指导思想和原则：", ["坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，完整准确全面贯彻新时代党的治疆方略，聚焦社会稳定和长治久安总目标，为推进中国式现代化博州实践提供法治保障", "坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，引领、推动高质量发展", "符合宪法的规定、原则和精神，依照法定的权限和程序，从国家整体利益出发，维护社会主义法制的统一、尊严、权威", "坚持以人民为中心，坚持和发展全过程人民民主，尊重和保障人权，保障和促进社会公平正义"]⟩
theorem rule_1d541eeecafa_3 (e : Evidence) (k : Nat) (s : String)
    (h : check_1d541eeecafa_3.items[k]? = some s) (a : eligible e s) :
    review check_1d541eeecafa_3 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_1d541eeecafa_3 e k s h a
example : tests check_1d541eeecafa_3 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《博尔塔拉蒙古自治州语言文字工作管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ea482865b6d39
原文节选
第七条（节选）　县级以上人民政府在开展语言文字工作中应当履行以下职责：（一）宣传、贯彻、执行国家、自治区、自治州语言文字法律、法规、政策，保证本条例的实施；（二）研究解决语言文字工作中的重大事项；（三）制定语言文字发展规划；（四）统筹翻译力量，合理配备翻译人员，依法保障翻译人员待遇。
清单义务适用
-/
def check_31e098dac39d_7 : Rule := ⟨.duty, "县级以上人民政府在开展语言文字工作中应当履行以下职责：", ["宣传、贯彻、执行国家、自治区、自治州语言文字法律、法规、政策，保证本条例的实施", "研究解决语言文字工作中的重大事项", "制定语言文字发展规划", "统筹翻译力量，合理配备翻译人员，依法保障翻译人员待遇"]⟩
theorem rule_31e098dac39d_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_31e098dac39d_7.items[k]? = some s) (a : eligible e s) :
    review check_31e098dac39d_7 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_31e098dac39d_7 e k s h a
example : tests check_31e098dac39d_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
