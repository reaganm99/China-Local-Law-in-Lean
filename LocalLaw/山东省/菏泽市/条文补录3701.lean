import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《菏泽市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc77d2465502
原文节选
第二十三条（节选）　承办单位及其工作人员在诉求办理过程中存在推诿扯皮、弄虚作假、不作为、乱作为、工作作风粗暴、服务质量差等情形，造成负面影响或者严重后果的，市、县（区）热线工作机构应当按程序将相关问题线索移交同级纪检监察机关进行处理。
条件履责分支核对
-/
def check_53de64e33115_23 : Rule := ⟨"承办单位及其工作人员在诉求办理过程中存在推诿扯皮、弄虚作假、不作为、乱作为、工作作风粗暴、服务质量差等情形，造成负面影响或者严重后果的", .caseFact, "市、县（区）热线工作机构", .duty, "按程序将相关问题线索移交同级纪检监察机关进行处理"⟩
theorem rule_53de64e33115_23 (e : Evidence) :
    favorable (review check_53de64e33115_23 e) ↔ supported check_53de64e33115_23 e :=
  review_iff check_53de64e33115_23 e
example : tests check_53de64e33115_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《菏泽市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f052fd1fd2a9f
原文节选
第二十四条（节选）　符合法定要求的电子材料与纸质材料具有同等法律效力，已收取电子材料的，不得要求提供纸质材料。
条件禁令分支核对
-/
def check_0a599f01b7f1_24 : Rule := ⟨"符合法定要求的电子材料与纸质材料具有同等法律效力，已收取电子材料的", .caseFact, "", .ban, "要求提供纸质材料"⟩
theorem rule_0a599f01b7f1_24 (e : Evidence) :
    favorable (review check_0a599f01b7f1_24 e) ↔ supported check_0a599f01b7f1_24 e :=
  review_iff check_0a599f01b7f1_24 e
example : tests check_0a599f01b7f1_24 =
    [.forbiddenAct, .pending, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《菏泽市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352026301dc8
原文节选
第二十六条（节选）　因发生突发事件等紧急情况，监护人暂时无法履行监护职责，儿童的生活处于无人照料状态的，儿童住所地的居民委员会、村民委员会或者民政部门应当为儿童安排必要的临时生活照料措施。
条件履责分支核对
-/
def check_6fca230784dc_26 : Rule := ⟨"因发生突发事件等紧急情况，监护人暂时无法履行监护职责，儿童的生活处于无人照料状态的", .caseFact, "儿童住所地的居民委员会、村民委员会或者民政部门", .duty, "为儿童安排必要的临时生活照料措施"⟩
theorem rule_6fca230784dc_26 (e : Evidence) :
    favorable (review check_6fca230784dc_26 e) ↔ supported check_6fca230784dc_26 e :=
  review_iff check_6fca230784dc_26 e
example : tests check_6fca230784dc_26 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
原文节选
第四十八条（节选）　地方性法规案经常务委员会会议审议后，常务委员会认为有必要提请市人民代表大会审议的，应当提请市人民代表大会审议。
条件履责分支核对
-/
def check_fa0e2ee84748_48 : Rule := ⟨"地方性法规案经常务委员会会议审议后，常务委员会认为有必要提请市人民代表大会审议的", .caseFact, "", .duty, "提请市人民代表大会审议"⟩
theorem rule_fa0e2ee84748_48 (e : Evidence) :
    favorable (review check_fa0e2ee84748_48 e) ↔ supported check_fa0e2ee84748_48 e :=
  review_iff check_fa0e2ee84748_48 e
example : tests check_fa0e2ee84748_48 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《菏泽市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf7c03692f5c
原文节选
第十三条（节选）　地下管线建设单位在申请领取建设工程规划许可证前，应当到城建档案管理机构查询施工地段的地下管线工程档案，取得该施工地段的地下管线现状资料。
事前履责分支核对
-/
def check_8097b877f607_13 : Rule := ⟨"地下管线建设单位在申请领取建设工程规划许可证前", .before, "", .duty, "到城建档案管理机构查询施工地段的地下管线工程档案，取得该施工地段的地下管线现状资料"⟩
theorem rule_8097b877f607_13 (e : Evidence) :
    favorable (review check_8097b877f607_13 e) ↔ supported check_8097b877f607_13 e :=
  review_iff check_8097b877f607_13 e
example : tests check_8097b877f607_13 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
原文节选
第二十一条（节选）　在规划期限内符合《中华人民共和国城乡规划法》《山东省城乡规划条例》规定的法定条件确需修改的，应当按照法律、法规和本条例规定的程序进行修改、报批、公布和备案。
条件履责分支核对
-/
def check_9565b474d907_21 : Rule := ⟨"在规划期限内符合《中华人民共和国城乡规划法》《山东省城乡规划条例》规定的法定条件确需修改的", .caseFact, "", .duty, "按照法律、法规和本条例规定的程序进行修改、报批、公布和备案"⟩
theorem rule_9565b474d907_21 (e : Evidence) :
    favorable (review check_9565b474d907_21 e) ↔ supported check_9565b474d907_21 e :=
  review_iff check_9565b474d907_21 e
example : tests check_9565b474d907_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
