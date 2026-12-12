import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《唐山市水利工程管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878b8f03647
原文节选
第十三条（节选）　国有水利工程的管理范围和安全保护范围，由县级以上人民政府水行政主管部门会同有关部门根据省人民政府的规定提出方案，报同级人民政府批准后实施。
报批后单项程序核对
-/
def check_1e9999bb8be1_13 : Rule := ⟨"国有水利工程的管理范围和安全保护范围，由县级以上人民政府水行政主管部门会同有关部门根据省人民政府的规定提出方案，", "报", "同级人民政府", .approval, .implement, none⟩
theorem rule_1e9999bb8be1_13 (e : Evidence) : review check_1e9999bb8be1_13 e = .met ↔ inOrder check_1e9999bb8be1_13 e :=
  ordered_iff check_1e9999bb8be1_13 e
example : tests check_1e9999bb8be1_13 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《唐山市水利工程管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878b8f03647
原文节选
第十四条（节选）　集体或个人投资兴建的各类小型水利工程，其管理范围和安全保护范围由乡（镇）人民政府根据实际需要划定，报当地县级人民政府水行政主管部门批准后实施。
报批后单项程序核对
-/
def check_1e9999bb8be1_14 : Rule := ⟨"集体或个人投资兴建的各类小型水利工程，其管理范围和安全保护范围由乡（镇）人民政府根据实际需要划定，", "报", "当地县级人民政府水行政主管部门", .approval, .implement, none⟩
theorem rule_1e9999bb8be1_14 (e : Evidence) : review check_1e9999bb8be1_14 e = .met ↔ inOrder check_1e9999bb8be1_14 e :=
  ordered_iff check_1e9999bb8be1_14 e
example : tests check_1e9999bb8be1_14 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《唐山市社会信用建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca51f37746b74
原文节选
第十六条（节选）　市社会信用主管部门会同有关部门根据法律、法规和国家、省公共信用信息目录，在广泛征求相关市场主体、行业协会、专家学者以及社会公众意见后编制、更新公共信用信息补充目录，报本级人民政府批准后，向社会公布。
报批后单项程序核对
-/
def check_a34b40b41280_16 : Rule := ⟨"市社会信用主管部门会同有关部门根据法律、法规和国家、省公共信用信息目录，在广泛征求相关市场主体、行业协会、专家学者以及社会公众意见后编制、更新公共信用信息补充目录，", "报", "本级人民政府", .approval, .publicNotice, none⟩
theorem rule_a34b40b41280_16 (e : Evidence) : review check_a34b40b41280_16 e = .met ↔ inOrder check_a34b40b41280_16 e :=
  ordered_iff check_a34b40b41280_16 e
example : tests check_a34b40b41280_16 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
