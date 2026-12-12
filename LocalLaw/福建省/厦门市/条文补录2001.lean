import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《厦门市人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfd4d1650350
原文节选
第二十四条（节选）　办理代表建议、批评和意见应当遵循以下原则：（一）所提事项有条件解决的，应当尽快解决，并将办理结果答复代表；（二）所提事项受条件限制暂时无法解决的，应当列入工作计划，在计划期限内解决，并将解决问题的期限及方案明确答复代表；（三）所提事项因法律法规、政策规定或者受条件限制确实无法解决的，应当如实向代表说明情况；（四）所提事项属于上级有关机关或者组织职权范围的，应当及时向上级有关机关或者组织反映，并向代表说明情况。
清单义务适用
-/
def check_f8b6c7fc22d6_24 : Rule := ⟨.duty, "办理代表建议、批评和意见应当遵循以下原则：", ["所提事项有条件解决的，应当尽快解决，并将办理结果答复代表", "所提事项受条件限制暂时无法解决的，应当列入工作计划，在计划期限内解决，并将解决问题的期限及方案明确答复代表", "所提事项因法律法规、政策规定或者受条件限制确实无法解决的，应当如实向代表说明情况", "所提事项属于上级有关机关或者组织职权范围的，应当及时向上级有关机关或者组织反映，并向代表说明情况"]⟩
theorem rule_f8b6c7fc22d6_24 (e : Evidence) (k : Nat) (s : String)
    (h : check_f8b6c7fc22d6_24.items[k]? = some s) (a : eligible e s) :
    review check_f8b6c7fc22d6_24 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f8b6c7fc22d6_24 e k s h a
example : tests check_f8b6c7fc22d6_24 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《厦门市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3
原文节选
第十六条（节选）　主要道路两侧的建筑物、构筑物和其他设施的容貌应当符合以下规定：（一）建筑物、构筑物和设施的外部按照市人民政府的规定，进行清洗、粉刷和修饰；（二）建筑物的门前、屋顶、阳台和窗外，不得堆放、吊挂有碍市容的物品；（三）景观灯光设施建设要按照城市景观灯光规划，并符合环保、节能、宜居等要求，景观灯光设施的所有者、使用者或者管理者，应当加强景观灯光设施的日常维护管理，做到完好、整洁、美观和安全。
清单义务适用
-/
def check_d60bbb56fa37_16 : Rule := ⟨.duty, "主要道路两侧的建筑物、构筑物和其他设施的容貌应当符合以下规定：", ["建筑物、构筑物和设施的外部按照市人民政府的规定，进行清洗、粉刷和修饰", "建筑物的门前、屋顶、阳台和窗外，不得堆放、吊挂有碍市容的物品", "景观灯光设施建设要按照城市景观灯光规划，并符合环保、节能、宜居等要求，景观灯光设施的所有者、使用者或者管理者，应当加强景观灯光设施的日常维护管理，做到完好、整洁、美观和安全"]⟩
theorem rule_d60bbb56fa37_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_d60bbb56fa37_16.items[k]? = some s) (a : eligible e s) :
    review check_d60bbb56fa37_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d60bbb56fa37_16 e k s h a
example : tests check_d60bbb56fa37_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《厦门市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44e313465
原文节选
第十条（节选）　专职督学必须具备下列基本条件：（一）热爱社会主义教育事业；（二）熟悉教育法律、法规、规章和本辖区教育工作的基本情况；（三）具有大学本科以上学历或者具有中小学高级教师职称，有十年以上从事教育工作经验，熟悉教育、教学业务；（四）取得上级教育督导机构业务培训的结业证书；（五）遵纪守法，坚持原则，联系群众，依法办事。
清单义务适用
-/
def check_1a50c49f72fd_10 : Rule := ⟨.duty, "专职督学必须具备下列基本条件：", ["热爱社会主义教育事业", "熟悉教育法律、法规、规章和本辖区教育工作的基本情况", "具有大学本科以上学历或者具有中小学高级教师职称，有十年以上从事教育工作经验，熟悉教育、教学业务", "取得上级教育督导机构业务培训的结业证书", "遵纪守法，坚持原则，联系群众，依法办事"]⟩
theorem rule_1a50c49f72fd_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_1a50c49f72fd_10.items[k]? = some s) (a : eligible e s) :
    review check_1a50c49f72fd_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_1a50c49f72fd_10 e k s h a
example : tests check_1a50c49f72fd_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《厦门市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44e313465
原文节选
第十三条（节选）　教育督导机构可以采取下列方式开展督导工作：（一）召开座谈会，听取情况汇报；（二）查阅有关的书面文件、视听资料；（三）对有关人员进行访问、测试和问卷调查；（四）现场调查；（五）委托有关组织进行调查、检测、评估。
清单许可适用
-/
def check_1a50c49f72fd_13 : Rule := ⟨.option, "教育督导机构可以采取下列方式开展督导工作：", ["召开座谈会，听取情况汇报", "查阅有关的书面文件、视听资料", "对有关人员进行访问、测试和问卷调查", "现场调查", "委托有关组织进行调查、检测、评估"]⟩
theorem rule_1a50c49f72fd_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_1a50c49f72fd_13.items[k]? = some s) (a : eligible e s) :
    review check_1a50c49f72fd_13 e (k+1) = resolve .option (e.acted s) :=
  applicable check_1a50c49f72fd_13 e k s h a
example : tests check_1a50c49f72fd_13 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《厦门市最低生活保障办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da3df1cdc
原文节选
第十二条（节选）　申请时，应当提供以下证件和材料：（一）家庭成员户口簿、身份证等身份证件；（二）家庭收入证明和家庭财产申报材料。
清单义务适用
-/
def check_1ae0a8d58382_12 : Rule := ⟨.duty, "申请时，应当提供以下证件和材料：", ["家庭成员户口簿、身份证等身份证件", "家庭收入证明和家庭财产申报材料"]⟩
theorem rule_1ae0a8d58382_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_1ae0a8d58382_12.items[k]? = some s) (a : eligible e s) :
    review check_1ae0a8d58382_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_1ae0a8d58382_12 e k s h a
example : tests check_1ae0a8d58382_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
