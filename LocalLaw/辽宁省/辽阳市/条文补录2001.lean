import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《辽阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2ee08b297b5e
原文节选
第十七条（节选）　历史城区、历史文化名镇、历史文化名村、历史文化街区、历史地段的保护责任人应当履行以下保护责任：（一）保持保护范围内原有传统格局、历史风貌、空间尺度、与其相依存的自然景观和环境的完整性；（二）保持保护范围内整体环境的整洁美观；（三）开展日常巡查工作，及时制止危害历史文化遗产的行为，并告知有关部门；（四）采取有效措施完善消防、防灾等有关工作；（五）法律、法规规定的其他保护责任。
清单义务适用
-/
def check_645ab9e87136_17 : Rule := ⟨.duty, "历史城区、历史文化名镇、历史文化名村、历史文化街区、历史地段的保护责任人应当履行以下保护责任：", ["保持保护范围内原有传统格局、历史风貌、空间尺度、与其相依存的自然景观和环境的完整性", "保持保护范围内整体环境的整洁美观", "开展日常巡查工作，及时制止危害历史文化遗产的行为，并告知有关部门", "采取有效措施完善消防、防灾等有关工作", "法律、法规规定的其他保护责任"]⟩
theorem rule_645ab9e87136_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_645ab9e87136_17.items[k]? = some s) (a : eligible e s) :
    review check_645ab9e87136_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_645ab9e87136_17 e k s h a
example : tests check_645ab9e87136_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《辽阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2ee08b297b5e
原文节选
第十八条（节选）　历史建筑的保护责任人应当履行以下保护责任：（一）日常维护和修缮，保持原有历史建筑的高度、体量、内部结构、外观、色彩等特征；（二）保障历史建筑结构安全，确保消防、防灾等设施、设备、通道的正常使用，发现险情及时采取排险措施，并向有关部门报告；（三）转让、出租、出借时，转让人、出租人、出借人应当明确告知受让人、承租人、使用人对历史建筑的保护使用要求和法律责任；（四）法律、法规规定的其他保护责任。
清单义务适用
-/
def check_645ab9e87136_18 : Rule := ⟨.duty, "历史建筑的保护责任人应当履行以下保护责任：", ["日常维护和修缮，保持原有历史建筑的高度、体量、内部结构、外观、色彩等特征", "保障历史建筑结构安全，确保消防、防灾等设施、设备、通道的正常使用，发现险情及时采取排险措施，并向有关部门报告", "转让、出租、出借时，转让人、出租人、出借人应当明确告知受让人、承租人、使用人对历史建筑的保护使用要求和法律责任", "法律、法规规定的其他保护责任"]⟩
theorem rule_645ab9e87136_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_645ab9e87136_18.items[k]? = some s) (a : eligible e s) :
    review check_645ab9e87136_18 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_645ab9e87136_18 e k s h a
example : tests check_645ab9e87136_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《辽阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2ee08b297b5e
原文节选
第二十三条（节选）　历史建筑档案应当包括下列内容：（一）历史建筑的艺术特征、历史特征、建设年代及稀有程度；（二）历史建筑的有关技术资料；（三）历史建筑的使用现状和权属变化情况；（四）历史建筑的修缮、装饰装修过程中形成的文字、图纸、图片、影像等资料；（五）历史建筑的测绘信息记录和相关资料。
清单义务适用
-/
def check_645ab9e87136_23 : Rule := ⟨.duty, "历史建筑档案应当包括下列内容：", ["历史建筑的艺术特征、历史特征、建设年代及稀有程度", "历史建筑的有关技术资料", "历史建筑的使用现状和权属变化情况", "历史建筑的修缮、装饰装修过程中形成的文字、图纸、图片、影像等资料", "历史建筑的测绘信息记录和相关资料"]⟩
theorem rule_645ab9e87136_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_645ab9e87136_23.items[k]? = some s) (a : eligible e s) :
    review check_645ab9e87136_23 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_645ab9e87136_23 e k s h a
example : tests check_645ab9e87136_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
