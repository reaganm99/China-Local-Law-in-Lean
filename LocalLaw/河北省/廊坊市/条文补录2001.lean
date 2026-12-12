import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《廊坊市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034aed7e81463
原文节选
第三十二条（节选）　任何单位或者个人不得实施下列影响村容村貌的行为：（一）侵占、损毁公共绿地、广场、道路及其配套设施；（二）损害或者擅自砍伐林木；（三）随处张贴、悬挂、喷涂广告或者刻画；（四）擅自在公共区域修建临时建筑物和其他设施；（五）乱垛柴草、乱堆粪土和建筑残料；（六）其他影响村容村貌的行为。
清单禁止适用
-/
def check_863980df5f08_32 : Rule := ⟨.prohibition, "任何单位或者个人不得实施下列影响村容村貌的行为：", ["侵占、损毁公共绿地、广场、道路及其配套设施", "损害或者擅自砍伐林木", "随处张贴、悬挂、喷涂广告或者刻画", "擅自在公共区域修建临时建筑物和其他设施", "乱垛柴草、乱堆粪土和建筑残料", "其他影响村容村貌的行为"]⟩
theorem rule_863980df5f08_32 (e : Evidence) (k : Nat) (s : String)
    (h : check_863980df5f08_32.items[k]? = some s) (a : eligible e s) :
    review check_863980df5f08_32 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_863980df5f08_32 e k s h a
example : tests check_863980df5f08_32 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《廊坊市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b730f40850e2
原文节选
第十二条（节选）　志愿者应当履行以下义务：（一）接受志愿服务组织安排的志愿服务培训和活动；（二）履行志愿服务承诺或者协议约定；（三）因故不能按照约定提供志愿服务时，应当及时告知志愿服务组织和志愿服务对象；（四）尊重志愿服务对象的意愿、人格、隐私，不得损害其合法权益；（五）不得向志愿服务对象索取或者变相索取报酬；（六）不得利用志愿者身份组织、参与营利性或者违背社会公德的活动；（七）维护志愿者和志愿服务组织的形象、声誉；（八）法律、法规和志愿服务组织章程规定的其他义务。
清单义务适用
-/
def check_17ad3fe628fc_12 : Rule := ⟨.duty, "志愿者应当履行以下义务：", ["接受志愿服务组织安排的志愿服务培训和活动", "履行志愿服务承诺或者协议约定", "因故不能按照约定提供志愿服务时，应当及时告知志愿服务组织和志愿服务对象", "尊重志愿服务对象的意愿、人格、隐私，不得损害其合法权益", "不得向志愿服务对象索取或者变相索取报酬", "不得利用志愿者身份组织、参与营利性或者违背社会公德的活动", "维护志愿者和志愿服务组织的形象、声誉", "法律、法规和志愿服务组织章程规定的其他义务"]⟩
theorem rule_17ad3fe628fc_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_17ad3fe628fc_12.items[k]? = some s) (a : eligible e s) :
    review check_17ad3fe628fc_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_17ad3fe628fc_12 e k s h a
example : tests check_17ad3fe628fc_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《廊坊市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b730f40850e2
原文节选
第十六条（节选）　志愿服务组织应当履行以下职责：（一）依照章程制定志愿服务工作制度和志愿服务计划并组织实施；（二）发布志愿服务信息；（三）负责志愿者的招募、注册、培训、服务记录、考核和激励等工作，根据志愿者的要求无偿、如实出具志愿服务相关证明；（四）依法筹集、使用和管理志愿服务资金、物资；（五）维护志愿者的合法权益，为志愿者提供必要的帮助和保障；（六）组织志愿服务宣传、合作与交流活动；（七）履行法律、法规和志愿服务组织章程规定的其他职责。
清单义务适用
-/
def check_17ad3fe628fc_16 : Rule := ⟨.duty, "志愿服务组织应当履行以下职责：", ["依照章程制定志愿服务工作制度和志愿服务计划并组织实施", "发布志愿服务信息", "负责志愿者的招募、注册、培训、服务记录、考核和激励等工作，根据志愿者的要求无偿、如实出具志愿服务相关证明", "依法筹集、使用和管理志愿服务资金、物资", "维护志愿者的合法权益，为志愿者提供必要的帮助和保障", "组织志愿服务宣传、合作与交流活动", "履行法律、法规和志愿服务组织章程规定的其他职责"]⟩
theorem rule_17ad3fe628fc_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_17ad3fe628fc_16.items[k]? = some s) (a : eligible e s) :
    review check_17ad3fe628fc_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_17ad3fe628fc_16 e k s h a
example : tests check_17ad3fe628fc_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
