import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《泉州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d370744f93f9f
原文节选
第十七条（节选）　历史城区、历史文化街区的保护责任人应当履行下列保护责任：（一）落实保护规划要求；（二）保持保护范围传统格局、历史风貌、空间尺度和历史环境要素的完整性；（三）改善优化公共服务、市政交通、城市安全等设施以及人居环境；（四）发掘、展示历史文化和景观价值；（五）组织开展日常巡查，及时处置危害行为；（六）做好防火、防盗、防灾等安全工作。
清单义务适用
-/
def check_5233eeaf1b03_17 : Rule := ⟨.duty, "历史城区、历史文化街区的保护责任人应当履行下列保护责任：", ["落实保护规划要求", "保持保护范围传统格局、历史风貌、空间尺度和历史环境要素的完整性", "改善优化公共服务、市政交通、城市安全等设施以及人居环境", "发掘、展示历史文化和景观价值", "组织开展日常巡查，及时处置危害行为", "做好防火、防盗、防灾等安全工作"]⟩
theorem rule_5233eeaf1b03_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_5233eeaf1b03_17.items[k]? = some s) (a : eligible e s) :
    review check_5233eeaf1b03_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5233eeaf1b03_17 e k s h a
example : tests check_5233eeaf1b03_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《泉州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d370744f93f9f
原文节选
第二十三条（节选）　历史建筑保护责任人应当履行下列保护责任：（一）日常维护和修缮，保持原有的传统格局和历史风貌特征；（二）保障结构安全，确保消防、防灾等设施和设备的正常使用，发现安全隐患、险情后及时采取隐患排险措施，并向所在地人民政府或者住房和城乡建设、应急管理等主管部门以及消防救援机构报告；（三）转让、出租、出借历史建筑的，与受让人、承租人、使用人书面约定双方的保护责任；（四）法律、法规规定的其他保护责任。
清单义务适用
-/
def check_5233eeaf1b03_23 : Rule := ⟨.duty, "历史建筑保护责任人应当履行下列保护责任：", ["日常维护和修缮，保持原有的传统格局和历史风貌特征", "保障结构安全，确保消防、防灾等设施和设备的正常使用，发现安全隐患、险情后及时采取隐患排险措施，并向所在地人民政府或者住房和城乡建设、应急管理等主管部门以及消防救援机构报告", "转让、出租、出借历史建筑的，与受让人、承租人、使用人书面约定双方的保护责任", "法律、法规规定的其他保护责任"]⟩
theorem rule_5233eeaf1b03_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_5233eeaf1b03_23.items[k]? = some s) (a : eligible e s) :
    review check_5233eeaf1b03_23 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5233eeaf1b03_23 e k s h a
example : tests check_5233eeaf1b03_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
