import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《衢州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f9b6e5009
原文节选
第四十九条（节选）　地方性法规草案的说明应当包括以下内容：（一）制定或者修改地方性法规的必要性、可行性和有关依据；（二）地方性法规草案的适用范围和主要内容；（三）起草过程中对重大分歧意见的协调处理情况；（四）其他应当说明的事项。
清单义务适用
-/
def check_d830d133f043_49 : Rule := ⟨.duty, "地方性法规草案的说明应当包括以下内容：", ["制定或者修改地方性法规的必要性、可行性和有关依据", "地方性法规草案的适用范围和主要内容", "起草过程中对重大分歧意见的协调处理情况", "其他应当说明的事项"]⟩
theorem rule_d830d133f043_49 (e : Evidence) (k : Nat) (s : String)
    (h : check_d830d133f043_49.items[k]? = some s) (a : eligible e s) :
    review check_d830d133f043_49 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d830d133f043_49 e k s h a
example : tests check_d830d133f043_49 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《衢州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0b134d11aa4
原文节选
第八条（节选）　村（居）民委员会应当做好下列居家养老服务工作：（一）登记居家老年人基本信息、服务需求等；（二）宣传居家养老服务政策，提供居家养老服务资源信息，收集处理居家养老服务的意见建议；（三）定期探访高龄、独居、特殊困难等居家老年人，掌握老年人生活基本情况，帮助解决问题并做好探访记录；（四）组织开展适合居家老年人的互助养老、文体娱乐、志愿服务等活动；（五）教育和引导村（居）民依法履行赡养和扶养义务，调解养老纠纷；（六）其他居家养老服务相关工作。
清单义务适用
-/
def check_e7d352b9b692_8 : Rule := ⟨.duty, "村（居）民委员会应当做好下列居家养老服务工作：", ["登记居家老年人基本信息、服务需求等", "宣传居家养老服务政策，提供居家养老服务资源信息，收集处理居家养老服务的意见建议", "定期探访高龄、独居、特殊困难等居家老年人，掌握老年人生活基本情况，帮助解决问题并做好探访记录", "组织开展适合居家老年人的互助养老、文体娱乐、志愿服务等活动", "教育和引导村（居）民依法履行赡养和扶养义务，调解养老纠纷", "其他居家养老服务相关工作"]⟩
theorem rule_e7d352b9b692_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_e7d352b9b692_8.items[k]? = some s) (a : eligible e s) :
    review check_e7d352b9b692_8 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e7d352b9b692_8 e k s h a
example : tests check_e7d352b9b692_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《衢州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a9397073958
原文节选
第十三条（节选）　开展城市更新活动应当采取下列措施落实海绵城市建设要求：（一）改造现有雨水管网和内河排涝设施，提高雨水排放能力；（二）改造现有城市内涝积水点，实现城市内涝积水点动态清零；（三）增加可透水铺装面积比例，延长降雨产流时间；（四）统筹周边区域海绵城市建设需求。
清单义务适用
-/
def check_bf81089d071e_13 : Rule := ⟨.duty, "开展城市更新活动应当采取下列措施落实海绵城市建设要求：", ["改造现有雨水管网和内河排涝设施，提高雨水排放能力", "改造现有城市内涝积水点，实现城市内涝积水点动态清零", "增加可透水铺装面积比例，延长降雨产流时间", "统筹周边区域海绵城市建设需求"]⟩
theorem rule_bf81089d071e_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_bf81089d071e_13.items[k]? = some s) (a : eligible e s) :
    review check_bf81089d071e_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_bf81089d071e_13 e k s h a
example : tests check_bf81089d071e_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
