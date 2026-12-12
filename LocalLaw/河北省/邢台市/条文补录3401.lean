import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《邢台市城乡生活垃圾处理一体化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688352e3d11988
原文节选
第三十二条（节选）　环境卫生行政主管部门工作人员及其他执法人员有下列行为之一的，依法对主管人员和直接责任人员给予处分；构成犯罪的，依法追究刑事责任：（一）不依照法定程序进行行政执法的；（二）收取罚款未出具罚没收据的；（三）打骂、侮辱当事人的；（四）故意损坏、擅自处理或者侵占当事人物品的；（五）对应当受理的举报、投诉不受理，对已受理的举报、投诉不调查、不处理的；（六）其他玩忽职守、滥用职权、徇私舞弊的。
列举行为处分核对
-/
def check_46c7c08395e7_32 : Rule := ⟨"环境卫生行政主管部门工作人员及其他执法人员", "依法对主管人员和直接责任人员给予处分", none, some "主管人员和直接责任人员", .discipline,
    "不依照法定程序进行行政执法的", ["收取罚款未出具罚没收据的", "打骂、侮辱当事人的", "故意损坏、擅自处理或者侵占当事人物品的", "对应当受理的举报、投诉不受理，对已受理的举报、投诉不调查、不处理的", "其他玩忽职守、滥用职权、徇私舞弊的"]⟩
theorem rule_46c7c08395e7_32 (e : Evidence) :
    review check_46c7c08395e7_32 e = .matched ↔ supported check_46c7c08395e7_32 e :=
  matched_iff check_46c7c08395e7_32 e
example : tests check_46c7c08395e7_32 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《邢台市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548
原文节选
第六十条（节选）　市、县级城市市容和环境卫生行政主管部门和其他有关部门及其工作人员在城市市容和环境卫生管理活动中滥用职权、玩忽职守、徇私舞弊、弄虚作假的，依法给予处分；
履职行为处分核对
-/
def check_b29cbe1416e3_60 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "市、县级城市市容和环境卫生行政主管部门和其他有关部门及其工作人员在城市市容和环境卫生管理活动中滥用职权、玩忽职守、徇私舞弊、弄虚作假的", []⟩
theorem rule_b29cbe1416e3_60 (e : Evidence) :
    review check_b29cbe1416e3_60 e = .matched ↔ supported check_b29cbe1416e3_60 e :=
  matched_iff check_b29cbe1416e3_60 e
example : tests check_b29cbe1416e3_60 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《邢台市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174670a67017467cf9922034a
原文节选
第四十五条（节选）　市、县级人民政府或者城镇供水主管部门、其他有关部门及其工作人员在城镇供水用水管理工作中有玩忽职守、滥用职权、徇私舞弊等行为的，由有关机关依法给予处分。
履职行为处分核对
-/
def check_70730fdfe497_45 : Rule := ⟨"", "由有关机关依法给予处分", some "有关机关", none, .discipline,
    "市、县级人民政府或者城镇供水主管部门、其他有关部门及其工作人员在城镇供水用水管理工作中有玩忽职守、滥用职权、徇私舞弊等行为的", []⟩
theorem rule_70730fdfe497_45 (e : Evidence) :
    review check_70730fdfe497_45 e = .matched ↔ supported check_70730fdfe497_45 e :=
  matched_iff check_70730fdfe497_45 e
example : tests check_70730fdfe497_45 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《邢台市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a64f9a30aab
原文节选
第二十七条（节选）　水行政主管部门和其他有关部门及其工作人员有下列行为之一的，对负有责任的主管人员和其他责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）不执行或擅自修改已批准的河道采砂规划的；（二）违规审批发放河道采砂许可证的；（三）不履行监督管理职责，造成河道采砂秩序混乱或者重大安全责任事故的；（四）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为行政处分核对
-/
def check_f451e0e16617_27 : Rule := ⟨"水行政主管部门和其他有关部门及其工作人员", "对负有责任的主管人员和其他责任人员依法给予行政处分", none, some "负有责任的主管人员和其他责任人员", .administrative,
    "不执行或擅自修改已批准的河道采砂规划的", ["违规审批发放河道采砂许可证的", "不履行监督管理职责，造成河道采砂秩序混乱或者重大安全责任事故的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_f451e0e16617_27 (e : Evidence) :
    review check_f451e0e16617_27 e = .matched ↔ supported check_f451e0e16617_27 e :=
  matched_iff check_f451e0e16617_27 e
example : tests check_f451e0e16617_27 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
