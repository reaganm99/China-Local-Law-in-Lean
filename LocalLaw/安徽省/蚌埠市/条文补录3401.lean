import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《蚌埠市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975223de4d316e
原文节选
第五十一条（节选）　违反本条例规定，市、县（区）人民政府物业管理主管部门、街道办事处、乡镇人民政府或者其他有关部门及其工作人员在物业管理活动中有滥用职权、玩忽职守、徇私舞弊等行为的，由有关机关按照管理权限对直接负责的主管人员和其他直接责任人员，依法给予处分。
履职行为处分核对
-/
def check_95f0f617c283_51 : Rule := ⟨"", "由有关机关按照管理权限对直接负责的主管人员和其他直接责任人员，依法给予处分", some "有关机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反本条例规定，市、县（区）人民政府物业管理主管部门、街道办事处、乡镇人民政府或者其他有关部门及其工作人员在物业管理活动中有滥用职权、玩忽职守、徇私舞弊等行为的", []⟩
theorem rule_95f0f617c283_51 (e : Evidence) :
    review check_95f0f617c283_51 e = .matched ↔ supported check_95f0f617c283_51 e :=
  matched_iff check_95f0f617c283_51 e
example : tests check_95f0f617c283_51 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《蚌埠市医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853d88363a3d
原文节选
第二十四条（节选）　卫生健康、生态环境或者其他有关部门及其工作人员，违反本条例规定，在医疗废物管理活动中玩忽职守、滥用职权、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_9a7985cd02ea_24 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "卫生健康、生态环境或者其他有关部门及其工作人员，违反本条例规定，在医疗废物管理活动中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_9a7985cd02ea_24 (e : Evidence) :
    review check_9a7985cd02ea_24 e = .matched ↔ supported check_9a7985cd02ea_24 e :=
  matched_iff check_9a7985cd02ea_24 e
example : tests check_9a7985cd02ea_24 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《蚌埠市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203ad7df05e2
原文节选
第三十一条（节选）　市、县（区）人民政府有关部门、乡镇人民政府和街道办事处及其工作人员在居家养老服务工作中滥用职权、玩忽职守、徇私舞弊的，由有关机关按照管理权限对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_6bc60f43a4a2_31 : Rule := ⟨"", "由有关机关按照管理权限对直接负责的主管人员和其他直接责任人员依法给予处分", some "有关机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "市、县（区）人民政府有关部门、乡镇人民政府和街道办事处及其工作人员在居家养老服务工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_6bc60f43a4a2_31 (e : Evidence) :
    review check_6bc60f43a4a2_31 e = .matched ↔ supported check_6bc60f43a4a2_31 e :=
  matched_iff check_6bc60f43a4a2_31 e
example : tests check_6bc60f43a4a2_31 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《蚌埠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853d46172d80
原文节选
第三十九条（节选）　有关部门和单位及其工作人员在文明行为促进工作中有下列行为之一的，由有关机关对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）在文明创建活动中不履行或者不正确履行职责的；（二）违反文明执法、文明办事、文明服务规定造成一定社会影响的；（三）对违法不文明行为和举报、投诉不依法查处的；（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_21fdee3ac3dc_39 : Rule := ⟨"有关部门和单位及其工作人员在文明行为促进工作中", "由有关机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有关机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "在文明创建活动中不履行或者不正确履行职责的", ["违反文明执法、文明办事、文明服务规定造成一定社会影响的", "对违法不文明行为和举报、投诉不依法查处的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_21fdee3ac3dc_39 (e : Evidence) :
    review check_21fdee3ac3dc_39 e = .matched ↔ supported check_21fdee3ac3dc_39 e :=
  matched_iff check_21fdee3ac3dc_39 e
example : tests check_21fdee3ac3dc_39 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《蚌埠市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b8481307152d7
原文节选
第十七条（节选）　负有电动自行车监督管理职责的相关部门及其工作人员在电动自行车监督管理工作中，有下列情形之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任：（一）不依法履行电动自行车生产、销售监督管理职责；（二）发现违法行为不予查处或者接到举报投诉不予处理；（三）对不符合条件的电动自行车予以登记；（四）对符合条件的电动自行车不予登记；（五）无法定依据或者违反法定程序执法；（六）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_e43c8de0c809_17 : Rule := ⟨"负有电动自行车监督管理职责的相关部门及其工作人员在电动自行车监督管理工作中，", "对直接负责的主管人员和其他直接责任人员，依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "不依法履行电动自行车生产、销售监督管理职责", ["发现违法行为不予查处或者接到举报投诉不予处理", "对不符合条件的电动自行车予以登记", "对符合条件的电动自行车不予登记", "无法定依据或者违反法定程序执法", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_e43c8de0c809_17 (e : Evidence) :
    review check_e43c8de0c809_17 e = .matched ↔ supported check_e43c8de0c809_17 e :=
  matched_iff check_e43c8de0c809_17 e
example : tests check_e43c8de0c809_17 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《蚌埠市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4f01a72efe
原文节选
第四十四条（节选）　违反本条例规定，市、县（区）人民政府卫生健康主管部门和其他有关部门、单位在院前医疗急救管理活动中滥用职权、玩忽职守、徇私舞弊的，由有关机关按照管理权限对直接负责的主管人员和其他直接责任人员，依法给予处分。
履职行为处分核对
-/
def check_58d3bbc0e1b1_44 : Rule := ⟨"", "由有关机关按照管理权限对直接负责的主管人员和其他直接责任人员，依法给予处分", some "有关机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反本条例规定，市、县（区）人民政府卫生健康主管部门和其他有关部门、单位在院前医疗急救管理活动中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_58d3bbc0e1b1_44 (e : Evidence) :
    review check_58d3bbc0e1b1_44 e = .matched ↔ supported check_58d3bbc0e1b1_44 e :=
  matched_iff check_58d3bbc0e1b1_44 e
example : tests check_58d3bbc0e1b1_44 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
