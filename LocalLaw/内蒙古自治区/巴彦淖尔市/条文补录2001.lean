import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《巴彦淖尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190957d7f5e10bf
原文节选
第四条（节选）　市人民代表大会及其常务委员会立法活动应当遵循以下指导思想和原则：（一）坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，推进中国特色社会主义法治体系建设，保障在法治轨道上全面建设社会主义现代化国家；（二）坚持以铸牢中华民族共同体意识为工作主线，全面推进中华民族共有精神家园建设，推动各民族共同走向社会主义现代化，促进各民族交往交流交融，提升民族事务治理体系和治理能力现代化水平；（三）坚持以经济建设为中心，坚持改革开放，完整、准确、全面贯彻新发展理念，推动巴彦淖尔市高质量发展，保障以中国式现代化全面推进中华民族伟大复兴；（四）符合宪法的规定、原则和精神，依照法定的权限和程序，从国家整体利益出发，维护社会主义法制的统一、尊严、权威；（五）坚持和发展全过程人民民主，尊重和保障人权，保障和促进社会公平正义。
清单义务适用
-/
def check_d40e41838301_4 : Rule := ⟨.duty, "市人民代表大会及其常务委员会立法活动应当遵循以下指导思想和原则：", ["坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，推进中国特色社会主义法治体系建设，保障在法治轨道上全面建设社会主义现代化国家", "坚持以铸牢中华民族共同体意识为工作主线，全面推进中华民族共有精神家园建设，推动各民族共同走向社会主义现代化，促进各民族交往交流交融，提升民族事务治理体系和治理能力现代化水平", "坚持以经济建设为中心，坚持改革开放，完整、准确、全面贯彻新发展理念，推动巴彦淖尔市高质量发展，保障以中国式现代化全面推进中华民族伟大复兴", "符合宪法的规定、原则和精神，依照法定的权限和程序，从国家整体利益出发，维护社会主义法制的统一、尊严、权威", "坚持和发展全过程人民民主，尊重和保障人权，保障和促进社会公平正义"]⟩
theorem rule_d40e41838301_4 (e : Evidence) (k : Nat) (s : String)
    (h : check_d40e41838301_4.items[k]? = some s) (a : eligible e s) :
    review check_d40e41838301_4 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d40e41838301_4 e k s h a
example : tests check_d40e41838301_4 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《巴彦淖尔市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018543e56f9034b9
原文节选
第十条（节选）　个人申请养犬登记的，应当符合下列条件：（一）具有完全民事行为能力；（二）具有固定住所且独户居住；（三）法律法规规定的其他条件。
清单义务适用
-/
def check_dd0c30e2b8cb_10 : Rule := ⟨.duty, "个人申请养犬登记的，应当符合下列条件：", ["具有完全民事行为能力", "具有固定住所且独户居住", "法律法规规定的其他条件"]⟩
theorem rule_dd0c30e2b8cb_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_dd0c30e2b8cb_10.items[k]? = some s) (a : eligible e s) :
    review check_dd0c30e2b8cb_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_dd0c30e2b8cb_10 e k s h a
example : tests check_dd0c30e2b8cb_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《巴彦淖尔市城市客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4958bba012be
原文节选
第二十六条（节选）　申请网约出租汽车经营的车辆，应当符合以下条件：（一）七座及以下乘用车，车辆使用性质登记为预约出租客运；（二）安装符合规定的具有行驶记录、应急报警、录音录像功能的车载智能终端，按照要求接入行业监管平台，实时传输安全监管数据；（三）车辆技术性能符合运营安全相关标准；（四）法律、法规规定的其他条件。
清单义务适用
-/
def check_b15b544c0e05_26 : Rule := ⟨.duty, "申请网约出租汽车经营的车辆，应当符合以下条件：", ["七座及以下乘用车，车辆使用性质登记为预约出租客运", "安装符合规定的具有行驶记录、应急报警、录音录像功能的车载智能终端，按照要求接入行业监管平台，实时传输安全监管数据", "车辆技术性能符合运营安全相关标准", "法律、法规规定的其他条件"]⟩
theorem rule_b15b544c0e05_26 (e : Evidence) (k : Nat) (s : String)
    (h : check_b15b544c0e05_26.items[k]? = some s) (a : eligible e s) :
    review check_b15b544c0e05_26 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b15b544c0e05_26 e k s h a
example : tests check_b15b544c0e05_26 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
