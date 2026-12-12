import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《遵义历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069eaea620197
原文节选
第二十一条（节选）　保护责任人应当履行以下保护责任：（一）保持保护范围内建（构）筑物的传统格局、历史风貌、特色装饰、空间尺度和历史环境要素的完整性；（二）开展日常巡查，及时制止损毁历史文化遗产的行为，并告知相关行政管理部门；（三）保持保护范围内整洁美观；（四）确保消防、防灾等设施、通道的正常使用，发现险情及时采取排险措施；（五）法律、法规规定的其他责任。
清单义务适用
-/
def check_44cd8f29d895_21 : Rule := ⟨.duty, "保护责任人应当履行以下保护责任：", ["保持保护范围内建（构）筑物的传统格局、历史风貌、特色装饰、空间尺度和历史环境要素的完整性", "开展日常巡查，及时制止损毁历史文化遗产的行为，并告知相关行政管理部门", "保持保护范围内整洁美观", "确保消防、防灾等设施、通道的正常使用，发现险情及时采取排险措施", "法律、法规规定的其他责任"]⟩
theorem rule_44cd8f29d895_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_44cd8f29d895_21.items[k]? = some s) (a : eligible e s) :
    review check_44cd8f29d895_21 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_44cd8f29d895_21 e k s h a
example : tests check_44cd8f29d895_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《遵义历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069eaea620197
原文节选
第二十二条（节选）　保护责任人应当履行以下保护责任：（一）保持原有建筑的高度、体量、外观形象及色彩；（二）根据修缮技术规定对历史建筑、传统风貌建筑进行修缮；（三）保障结构安全，确保消防、防灾等设施、通道的正常使用，发现险情及时采取排险措施，并告知相关行政主管部门；（四）法律、法规规定的其他责任。
清单义务适用
-/
def check_44cd8f29d895_22 : Rule := ⟨.duty, "保护责任人应当履行以下保护责任：", ["保持原有建筑的高度、体量、外观形象及色彩", "根据修缮技术规定对历史建筑、传统风貌建筑进行修缮", "保障结构安全，确保消防、防灾等设施、通道的正常使用，发现险情及时采取排险措施，并告知相关行政主管部门", "法律、法规规定的其他责任"]⟩
theorem rule_44cd8f29d895_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_44cd8f29d895_22.items[k]? = some s) (a : eligible e s) :
    review check_44cd8f29d895_22 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_44cd8f29d895_22 e k s h a
example : tests check_44cd8f29d895_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《遵义市农村公路管理养护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199099586962ce0
原文节选
第三十一条（节选）　养护作业单位对农村公路进行养护作业时应当采取以下安全措施：（一）设置临时交通安全设施；（二）作业人员穿着统一的安全标志服；（三）作业车辆设置明显标志，开启危险报警闪光灯；（四）避让交通高峰时段；（五）法律法规规定的其他措施。
清单义务适用
-/
def check_be816bd445be_31 : Rule := ⟨.duty, "养护作业单位对农村公路进行养护作业时应当采取以下安全措施：", ["设置临时交通安全设施", "作业人员穿着统一的安全标志服", "作业车辆设置明显标志，开启危险报警闪光灯", "避让交通高峰时段", "法律法规规定的其他措施"]⟩
theorem rule_be816bd445be_31 (e : Evidence) (k : Nat) (s : String)
    (h : check_be816bd445be_31.items[k]? = some s) (a : eligible e s) :
    review check_be816bd445be_31 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_be816bd445be_31 e k s h a
example : tests check_be816bd445be_31 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文节选
第三条（节选）　制定地方性法规应当遵循以下原则：（一）坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导；（二）坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，保障推进中国式现代化的遵义实践；（三）符合宪法的规定、原则和精神，不得与宪法、法律、行政法规和省地方性法规相抵触，依照法定的权限和程序，维护社会主义法制的统一、尊严、权威；（四）坚持和发展全过程人民民主，体现人民意志，保障人民通过多种途径参与立法活动，尊重和保障人权，保障和促进社会公平正义；（五）适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任；（六）倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设；（七）适应改革需要，坚持在法治下推进改革和在改革中完善法治相统一，引导、推动、规范、保障相关改革，发挥法治在国家治理体系和治理能力现代化中的重要作用；（八）法规规范应当明确、具体，从本市实际出发，突出地方特色，具有实施性、补充性、探索性。
清单义务适用
-/
def check_125278d274f5_3 : Rule := ⟨.duty, "制定地方性法规应当遵循以下原则：", ["坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，保障推进中国式现代化的遵义实践", "符合宪法的规定、原则和精神，不得与宪法、法律、行政法规和省地方性法规相抵触，依照法定的权限和程序，维护社会主义法制的统一、尊严、权威", "坚持和发展全过程人民民主，体现人民意志，保障人民通过多种途径参与立法活动，尊重和保障人权，保障和促进社会公平正义", "适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任", "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设", "适应改革需要，坚持在法治下推进改革和在改革中完善法治相统一，引导、推动、规范、保障相关改革，发挥法治在国家治理体系和治理能力现代化中的重要作用", "法规规范应当明确、具体，从本市实际出发，突出地方特色，具有实施性、补充性、探索性"]⟩
theorem rule_125278d274f5_3 (e : Evidence) (k : Nat) (s : String)
    (h : check_125278d274f5_3.items[k]? = some s) (a : eligible e s) :
    review check_125278d274f5_3 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_125278d274f5_3 e k s h a
example : tests check_125278d274f5_3 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《遵义市市辖区集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e93d6c016d
原文节选
第二十五条（节选）　市辖区集中式饮用水水源一级保护区内，除适用本条例第二十三条、第二十四条规定外，还禁止从事下列活动：（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；（二）设置与供水需要无关的码头和停靠船舶；（三）从事旅游、游泳、垂钓、捕捞、露营、野炊、水上运动等其他可能污染饮用水水体的活动；（四）法律、法规禁止的其他行为。
清单禁止适用
-/
def check_45ea263bbe27_25 : Rule := ⟨.prohibition, "市辖区集中式饮用水水源一级保护区内，除适用本条例第二十三条、第二十四条规定外，还禁止从事下列活动：", ["新建、改建、扩建与供水设施和保护水源无关的建设项目", "设置与供水需要无关的码头和停靠船舶", "从事旅游、游泳、垂钓、捕捞、露营、野炊、水上运动等其他可能污染饮用水水体的活动", "法律、法规禁止的其他行为"]⟩
theorem rule_45ea263bbe27_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_45ea263bbe27_25.items[k]? = some s) (a : eligible e s) :
    review check_45ea263bbe27_25 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_45ea263bbe27_25 e k s h a
example : tests check_45ea263bbe27_25 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
