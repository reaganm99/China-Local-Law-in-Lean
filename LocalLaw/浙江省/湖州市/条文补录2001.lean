import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《湖州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd5eddab0833
原文节选
第四十九条（节选）　地方性法规草案的说明应当包括以下内容：（一）制定或者修改地方性法规的必要性、可行性和有关依据；（二）法规草案的适用范围和主要内容；（三）起草过程中对重大分歧意见的协调处理情况；（四）其他应当说明的事项。
清单义务适用
-/
def check_1a654801c6bd_49 : Rule := ⟨.duty, "地方性法规草案的说明应当包括以下内容：", ["制定或者修改地方性法规的必要性、可行性和有关依据", "法规草案的适用范围和主要内容", "起草过程中对重大分歧意见的协调处理情况", "其他应当说明的事项"]⟩
theorem rule_1a654801c6bd_49 (e : Evidence) (k : Nat) (s : String)
    (h : check_1a654801c6bd_49.items[k]? = some s) (a : eligible e s) :
    review check_1a654801c6bd_49 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_1a654801c6bd_49 e k s h a
example : tests check_1a654801c6bd_49 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018419a1b4d93650
原文节选
第二十条（节选）　市、区县人民政府应当向居家老年人提供下列服务：（一）为经济困难的失能老年人按照失能等级提供一定标准的居家养老服务；（二）为失能的高龄老年人提供每月不少于八十元标准的养老服务；（三）为高龄老年人发放高龄津贴；（四）为参加基本医疗保险的老年人提供定期免费体检；（五）为老年人购买意外伤害保险；（六）国家、省和市规定的其他服务。
清单义务适用
-/
def check_0f1d40b64078_20 : Rule := ⟨.duty, "市、区县人民政府应当向居家老年人提供下列服务：", ["为经济困难的失能老年人按照失能等级提供一定标准的居家养老服务", "为失能的高龄老年人提供每月不少于八十元标准的养老服务", "为高龄老年人发放高龄津贴", "为参加基本医疗保险的老年人提供定期免费体检", "为老年人购买意外伤害保险", "国家、省和市规定的其他服务"]⟩
theorem rule_0f1d40b64078_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_0f1d40b64078_20.items[k]? = some s) (a : eligible e s) :
    review check_0f1d40b64078_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0f1d40b64078_20 e k s h a
example : tests check_0f1d40b64078_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖州市桑基鱼塘系统保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8aebefc6610
原文节选
第十五条（节选）　桑基鱼塘系统保护区域内的桑基鱼塘经营权人应当履行下列保护义务：（一）按照国土空间总体规划确定的用途使用土地，保持桑基鱼塘系统的原生自然景观；（二）按照桑基鱼塘系统保护与利用技术性规范开展种植养殖；（三）修复退化的桑基鱼塘，对生长势差的桑树重新种植，对塌损严重的塘基予以整修，对存积过多的塘底淤泥进行清理；（四）采取其他有利于桑基鱼塘系统保护的措施。
清单义务适用
-/
def check_84f01610e703_15 : Rule := ⟨.duty, "桑基鱼塘系统保护区域内的桑基鱼塘经营权人应当履行下列保护义务：", ["按照国土空间总体规划确定的用途使用土地，保持桑基鱼塘系统的原生自然景观", "按照桑基鱼塘系统保护与利用技术性规范开展种植养殖", "修复退化的桑基鱼塘，对生长势差的桑树重新种植，对塌损严重的塘基予以整修，对存积过多的塘底淤泥进行清理", "采取其他有利于桑基鱼塘系统保护的措施"]⟩
theorem rule_84f01610e703_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_84f01610e703_15.items[k]? = some s) (a : eligible e s) :
    review check_84f01610e703_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_84f01610e703_15 e k s h a
example : tests check_84f01610e703_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖州市湖笔保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea3d08156ea
原文节选
第十四条（节选）　湖笔制作技艺传承人应当履行以下义务：（一）传授湖笔制作技艺，开展传承活动，报告传承情况；（二）配合相关部门征集、收购、整理和保存列入保护名录的实物、文献资料；（三）配合相关部门开展湖笔历史文化资源调查。
清单义务适用
-/
def check_c360b4b296aa_14 : Rule := ⟨.duty, "湖笔制作技艺传承人应当履行以下义务：", ["传授湖笔制作技艺，开展传承活动，报告传承情况", "配合相关部门征集、收购、整理和保存列入保护名录的实物、文献资料", "配合相关部门开展湖笔历史文化资源调查"]⟩
theorem rule_c360b4b296aa_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_c360b4b296aa_14.items[k]? = some s) (a : eligible e s) :
    review check_c360b4b296aa_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c360b4b296aa_14 e k s h a
example : tests check_c360b4b296aa_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdfc1fea2f4a
原文节选
第十三条（节选）　筹备组负责下列工作：（一）确认业主身份，确定业主人数、所拥有的专有部分面积；（二）确定首次业主大会会议召开的时间、地点、形式和内容；（三）草拟管理规约、业主大会议事规则；（四）确定首次业主大会会议表决规则；（五）制定业主委员会成员候选人产生办法，确定业主委员会成员候选人名单；（六）制定业主委员会选举办法；（七）召开首次业主大会会议的其他准备工作。
清单职责适用
-/
def check_4b20664d0edc_13 : Rule := ⟨.responsibility, "筹备组负责下列工作：", ["确认业主身份，确定业主人数、所拥有的专有部分面积", "确定首次业主大会会议召开的时间、地点、形式和内容", "草拟管理规约、业主大会议事规则", "确定首次业主大会会议表决规则", "制定业主委员会成员候选人产生办法，确定业主委员会成员候选人名单", "制定业主委员会选举办法", "召开首次业主大会会议的其他准备工作"]⟩
theorem rule_4b20664d0edc_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_4b20664d0edc_13.items[k]? = some s) (a : eligible e s) :
    review check_4b20664d0edc_13 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_4b20664d0edc_13 e k s h a
example : tests check_4b20664d0edc_13 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
