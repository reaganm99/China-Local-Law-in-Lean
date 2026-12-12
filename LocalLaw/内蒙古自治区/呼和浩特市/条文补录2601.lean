import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《呼和浩特市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a45b6e0d3442a
原文节选
第五十一条（节选）　违反本条例第三十九条第四项规定，物业服务人采取停止或者限制供水、供电、供热、供气以及限制业主进入小区、入户、使用电梯、车辆进出车位等方式催交或者变相催交物业服务费的，由物业行政主管部门责令限期改正；
限期指令核对
-/
def check_09efb66b2d87_51 : Rule := ⟨"违反本条例第三十九条第四项规定，物业服务人采取停止或者限制供水、供电、供热、供气以及限制业主进入小区、入户、使用电梯、车辆进出车位等方式催交或者变相催交物业服务费的", "物业行政主管部门", "", .deadline, "改正"⟩
theorem rule_09efb66b2d87_51 (e : Evidence) :
    review check_09efb66b2d87_51 e = .matched ↔ matched check_09efb66b2d87_51 e :=
  matched_iff check_09efb66b2d87_51 e
example : tests check_09efb66b2d87_51 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《呼和浩特市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93c5268159e7
原文节选
第三十二条（节选）　违反本条例的规定，对地名擅自命名、更名的，由有审批权的行政机关责令限期改正；
限期指令核对
-/
def check_9eac690d36ba_32 : Rule := ⟨"违反本条例的规定，对地名擅自命名、更名的", "有审批权的行政机关", "", .deadline, "改正"⟩
theorem rule_9eac690d36ba_32 (e : Evidence) :
    review check_9eac690d36ba_32 e = .matched ↔ matched check_9eac690d36ba_32 e :=
  matched_iff check_9eac690d36ba_32 e
example : tests check_9eac690d36ba_32 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《呼和浩特市城市中小学幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db836458c5557
原文节选
第十七条（节选）　擅自变更中小学、幼儿园布局规划的，由市人民政府责令限期改正，
限期指令核对
-/
def check_c2c3829f3f39_17 : Rule := ⟨"擅自变更中小学、幼儿园布局规划的", "市人民政府", "", .deadline, "改正"⟩
theorem rule_c2c3829f3f39_17 (e : Evidence) :
    review check_c2c3829f3f39_17 e = .matched ↔ matched check_c2c3829f3f39_17 e :=
  matched_iff check_c2c3829f3f39_17 e
example : tests check_c2c3829f3f39_17 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《呼和浩特市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887
原文节选
第六十五条（节选）　违反本条例规定，水质不符合国家有关标准的，由供水行政主管部门责令限期改正，
限期指令核对
-/
def check_b3d531296679_65 : Rule := ⟨"违反本条例规定，水质不符合国家有关标准的", "供水行政主管部门", "", .deadline, "改正"⟩
theorem rule_b3d531296679_65 (e : Evidence) :
    review check_b3d531296679_65 e = .matched ↔ matched check_b3d531296679_65 e :=
  matched_iff check_b3d531296679_65 e
example : tests check_b3d531296679_65 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《呼和浩特市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128864b913dea
原文节选
第三十二条（节选）　违反本条例规定，未依照法定程序办理工程竣工交接手续的，由市城乡建设行政主管部门责令限期改正，
限期指令核对
-/
def check_096d2dc21377_32 : Rule := ⟨"违反本条例规定，未依照法定程序办理工程竣工交接手续的", "市城乡建设行政主管部门", "", .deadline, "改正"⟩
theorem rule_096d2dc21377_32 (e : Evidence) :
    review check_096d2dc21377_32 e = .matched ↔ matched check_096d2dc21377_32 e :=
  matched_iff check_096d2dc21377_32 e
example : tests check_096d2dc21377_32 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《呼和浩特市基本菜田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dd8b6712c
原文节选
第二十二条（节选）　违反本条例规定，擅自改变基本菜田保护区规划的，由旗县以上人民政府责令改正。
责令事项核对
-/
def check_e87c20c9ba9e_22 : Rule := ⟨"违反本条例规定，擅自改变基本菜田保护区规划的", "旗县以上人民政府", "", .unmarked, "改正"⟩
theorem rule_e87c20c9ba9e_22 (e : Evidence) :
    review check_e87c20c9ba9e_22 e = .matched ↔ matched check_e87c20c9ba9e_22 e :=
  matched_iff check_e87c20c9ba9e_22 e
example : tests check_e87c20c9ba9e_22 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《呼和浩特市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48d6e88c0b15
原文节选
第四十三条（节选）　违反本条例规定，出租汽车经营者涂改、出租、出借经营许可证，或者以其他形式非法转让经营许可证的，由交通运输主管部门责令限期改正；
限期指令核对
-/
def check_36f1bc958b6e_43 : Rule := ⟨"违反本条例规定，出租汽车经营者涂改、出租、出借经营许可证，或者以其他形式非法转让经营许可证的", "交通运输主管部门", "", .deadline, "改正"⟩
theorem rule_36f1bc958b6e_43 (e : Evidence) :
    review check_36f1bc958b6e_43 e = .matched ↔ matched check_36f1bc958b6e_43 e :=
  matched_iff check_36f1bc958b6e_43 e
example : tests check_36f1bc958b6e_43 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《呼和浩特市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8d11474229c
原文节选
第二十二条（节选）　违反本条例规定，擅自移动湿地保护标志的，由市、旗县区人民政府林业草原主管部门责令限期改正；
限期指令核对
-/
def check_73999f8dd6fe_22 : Rule := ⟨"违反本条例规定，擅自移动湿地保护标志的", "市、旗县区人民政府林业草原主管部门", "", .deadline, "改正"⟩
theorem rule_73999f8dd6fe_22 (e : Evidence) :
    review check_73999f8dd6fe_22 e = .matched ↔ matched check_73999f8dd6fe_22 e :=
  matched_iff check_73999f8dd6fe_22 e
example : tests check_73999f8dd6fe_22 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《呼和浩特市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d716f8d186f
原文节选
第三十五条（节选）　违反本条例规定，直接取用地下水、地表水和取得非常规水配置的用水单位未办理用水计划的，由市、旗县区人民政府水行政主管部门责令限期改正，
限期指令核对
-/
def check_f1a076bad943_35 : Rule := ⟨"违反本条例规定，直接取用地下水、地表水和取得非常规水配置的用水单位未办理用水计划的", "市、旗县区人民政府水行政主管部门", "", .deadline, "改正"⟩
theorem rule_f1a076bad943_35 (e : Evidence) :
    review check_f1a076bad943_35 e = .matched ↔ matched check_f1a076bad943_35 e :=
  matched_iff check_f1a076bad943_35 e
example : tests check_f1a076bad943_35 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
