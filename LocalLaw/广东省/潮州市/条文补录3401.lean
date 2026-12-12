import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《潮州市凤凰山区域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176930eae9f22eb
原文节选
第二十六条（节选）　国家机关及其工作人员在凤凰山区域生态环境保护管理工作中有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）擅自变更凤凰山区域生态环境保护规划的；（二）违反规定审批开发建设项目的；（三）对交办案件或者群众举报处理不及时或者处理不当的；（四）被请求协助的机关无正当理由不履行协助义务的；（五）对生态环境违法行为进行包庇或者参与、提供信息的；（六）截留、挤占或者挪用生态环境保护资金的；（七）法律法规规定的其他违法行为。
列举行为处分核对
-/
def check_fcdadaa00a97_26 : Rule := ⟨"国家机关及其工作人员在凤凰山区域生态环境保护管理工作中", "依法给予处分", none, none, .discipline,
    "擅自变更凤凰山区域生态环境保护规划的", ["违反规定审批开发建设项目的", "对交办案件或者群众举报处理不及时或者处理不当的", "被请求协助的机关无正当理由不履行协助义务的", "对生态环境违法行为进行包庇或者参与、提供信息的", "截留、挤占或者挪用生态环境保护资金的", "法律法规规定的其他违法行为"]⟩
theorem rule_fcdadaa00a97_26 (e : Evidence) :
    review check_fcdadaa00a97_26 e = .matched ↔ supported check_fcdadaa00a97_26 e :=
  matched_iff check_fcdadaa00a97_26 e
example : tests check_fcdadaa00a97_26 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《潮州市工艺美术保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957ed8c03676
原文节选
第二十六条（节选）　有关部门及其工作人员有下列行为之一，依法给予处分；构成犯罪的，依法追究刑事责任：（一）泄露工作中知悉的工艺美术技艺秘密及其他商业秘密的；（二）遗失有关材料，给当事人造成重大损失的；（三）工作严重失职，致使应受保护的工艺美术品种和技艺未得到有效保护的；（四）收受贿赂的；（五）滥用职权、徇私舞弊、玩忽职守的。
列举行为处分核对
-/
def check_bf899bf67042_26 : Rule := ⟨"有关部门及其工作人员", "依法给予处分", none, none, .discipline,
    "泄露工作中知悉的工艺美术技艺秘密及其他商业秘密的", ["遗失有关材料，给当事人造成重大损失的", "工作严重失职，致使应受保护的工艺美术品种和技艺未得到有效保护的", "收受贿赂的", "滥用职权、徇私舞弊、玩忽职守的"]⟩
theorem rule_bf899bf67042_26 (e : Evidence) :
    review check_bf899bf67042_26 e = .matched ↔ supported check_bf899bf67042_26 e :=
  matched_iff check_bf899bf67042_26 e
example : tests check_bf899bf67042_26 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《潮州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168832621da18ac
原文节选
第二十七条（节选）　生态环境主管部门和其他负有扬尘污染防治监督管理职责的部门及其工作人员有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）对举报和投诉未及时处理或者未按规定及时移交有管辖权的部门处理的；（二）扬尘污染信息等应当依法公开而未公开的；（三）发现扬尘污染违法行为不予查处或者有其他包庇行为的；（四）滥用职权、玩忽职守、徇私舞弊的；（五）法律法规规定的其他违法行为。
列举行为处分核对
-/
def check_d550d5eb17b2_27 : Rule := ⟨"生态环境主管部门和其他负有扬尘污染防治监督管理职责的部门及其工作人员", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "对举报和投诉未及时处理或者未按规定及时移交有管辖权的部门处理的", ["扬尘污染信息等应当依法公开而未公开的", "发现扬尘污染违法行为不予查处或者有其他包庇行为的", "滥用职权、玩忽职守、徇私舞弊的", "法律法规规定的其他违法行为"]⟩
theorem rule_d550d5eb17b2_27 (e : Evidence) :
    review check_d550d5eb17b2_27 e = .matched ↔ supported check_d550d5eb17b2_27 e :=
  matched_iff check_d550d5eb17b2_27 e
example : tests check_d550d5eb17b2_27 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《潮州市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e958986fe36b8
原文节选
第三十九条（节选）　国家机关及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）违法决策或者滥用职权造成列入保护名录的红色文化资源及其历史风貌损毁、破坏的；（二）对发现的违法行为不及时查处或者有其他不依法履行职责行为，造成列入保护名录的红色文化资源损毁或者灭失等严重后果的；（三）违法使用红色文化资源保护利用经费的；（四）其他玩忽职守、滥用职权、徇私舞弊行为的。
列举行为处分核对
-/
def check_c27a8ab3f674_39 : Rule := ⟨"国家机关及其工作人员违反本条例规定，", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违法决策或者滥用职权造成列入保护名录的红色文化资源及其历史风貌损毁、破坏的", ["对发现的违法行为不及时查处或者有其他不依法履行职责行为，造成列入保护名录的红色文化资源损毁或者灭失等严重后果的", "违法使用红色文化资源保护利用经费的", "其他玩忽职守、滥用职权、徇私舞弊行为的"]⟩
theorem rule_c27a8ab3f674_39 (e : Evidence) :
    review check_c27a8ab3f674_39 e = .matched ↔ supported check_c27a8ab3f674_39 e :=
  matched_iff check_c27a8ab3f674_39 e
example : tests check_c27a8ab3f674_39 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《潮州市黄冈河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be02e630a3242
原文节选
第四十三条（节选）　各级人民政府及其负有黄冈河流域水环境保护职责的部门有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）因违法决策、未依法履行监管职责等造成重大水环境事件的；（二）违法实施行政许可、行政强制、行政处罚的；（三）发现水环境违法行为不予查处或者有其他包庇行为的；（四）篡改、伪造监测数据的；（五）截留、挤占或者挪用黄冈河流域水环境保护专项资金的；（六）依法应当公开水环境信息而未公开的；（七）有关法律法规规定的其他违法行为。
列举行为处分核对
-/
def check_e2c06bf84c40_43 : Rule := ⟨"各级人民政府及其负有黄冈河流域水环境保护职责的部门", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "因违法决策、未依法履行监管职责等造成重大水环境事件的", ["违法实施行政许可、行政强制、行政处罚的", "发现水环境违法行为不予查处或者有其他包庇行为的", "篡改、伪造监测数据的", "截留、挤占或者挪用黄冈河流域水环境保护专项资金的", "依法应当公开水环境信息而未公开的", "有关法律法规规定的其他违法行为"]⟩
theorem rule_e2c06bf84c40_43 (e : Evidence) :
    review check_e2c06bf84c40_43 e = .matched ↔ supported check_e2c06bf84c40_43 e :=
  matched_iff check_e2c06bf84c40_43 e
example : tests check_e2c06bf84c40_43 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
