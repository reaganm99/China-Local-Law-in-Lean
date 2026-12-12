import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《丹东市农村垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c90f054c08f8
原文节选
第二十五条（节选）　村（居）民委员会截留、挪用农村垃圾处理设施建设、运营经费和农村保洁员工资补助等资金，或者不履行法律、法规规定的其他义务的，由乡（镇）人民政府、街道办事处责令改正。
责令事项核对
-/
def check_78f27b9850b9_25 : Rule := ⟨"村（居）民委员会截留、挪用农村垃圾处理设施建设、运营经费和农村保洁员工资补助等资金，或者不履行法律、法规规定的其他义务的", "乡（镇）人民政府、街道办事处", "", .unmarked, "改正"⟩
theorem rule_78f27b9850b9_25 (e : Evidence) :
    review check_78f27b9850b9_25 e = .matched ↔ matched check_78f27b9850b9_25 e :=
  matched_iff check_78f27b9850b9_25 e
example : tests check_78f27b9850b9_25 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文节选
第五十一条（节选）　未取得建设工程规划许可证或者未按照建设工程规划许可证的内容进行建设的，由城乡规划主管部门责令停止建设；
责令事项核对
-/
def check_afed4ad3c930_51 : Rule := ⟨"未取得建设工程规划许可证或者未按照建设工程规划许可证的内容进行建设的", "城乡规划主管部门", "", .unmarked, "停止建设"⟩
theorem rule_afed4ad3c930_51 (e : Evidence) :
    review check_afed4ad3c930_51 e = .matched ↔ matched check_afed4ad3c930_51 e :=
  matched_iff check_afed4ad3c930_51 e
example : tests check_afed4ad3c930_51 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文节选
第五十二条（节选）　违反本条例第二十五条规定，未在施工现场设置建设工程规划许可公告牌的，由城乡规划主管部门责令限期改正。
限期指令核对
-/
def check_afed4ad3c930_52 : Rule := ⟨"违反本条例第二十五条规定，未在施工现场设置建设工程规划许可公告牌的", "城乡规划主管部门", "", .deadline, "改正"⟩
theorem rule_afed4ad3c930_52 (e : Evidence) :
    review check_afed4ad3c930_52 e = .matched ↔ matched check_afed4ad3c930_52 e :=
  matched_iff check_afed4ad3c930_52 e
example : tests check_afed4ad3c930_52 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文节选
第五十六条（节选）　设计、施工、监理等相关单位违反本条例第三十五条规定的，由城乡规划主管部门责令停止违法行为，
责令事项核对
-/
def check_afed4ad3c930_56 : Rule := ⟨"设计、施工、监理等相关单位违反本条例第三十五条规定的", "城乡规划主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_afed4ad3c930_56 (e : Evidence) :
    review check_afed4ad3c930_56 e = .matched ↔ matched check_afed4ad3c930_56 e :=
  matched_iff check_afed4ad3c930_56 e
example : tests check_afed4ad3c930_56 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《丹东市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882e5b7e1181e
原文节选
第四十六条（节选）　用户违反本条例第三十条之规定的，由供热行政主管部门责令限期改正；
限期指令核对
-/
def check_428261599381_46 : Rule := ⟨"用户违反本条例第三十条之规定的", "供热行政主管部门", "", .deadline, "改正"⟩
theorem rule_428261599381_46 (e : Evidence) :
    review check_428261599381_46 e = .matched ↔ matched check_428261599381_46 e :=
  matched_iff check_428261599381_46 e
example : tests check_428261599381_46 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《丹东市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882e5b7e1181e
原文节选
第四十七条（节选）　违反本条例规定，擅自改装、移动、覆盖、拆除、损坏共用供热设施和供热安全警示标识的，由供热行政主管部门责令限期改正；
限期指令核对
-/
def check_428261599381_47 : Rule := ⟨"违反本条例规定，擅自改装、移动、覆盖、拆除、损坏共用供热设施和供热安全警示标识的", "供热行政主管部门", "", .deadline, "改正"⟩
theorem rule_428261599381_47 (e : Evidence) :
    review check_428261599381_47 e = .matched ↔ matched check_428261599381_47 e :=
  matched_iff check_428261599381_47 e
example : tests check_428261599381_47 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《丹东市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c53cf27b03c6
原文节选
第四十七条（节选）　违反本条例第三十一条规定，因城市建设擅自填堵原有河道沟叉、贮水湖塘洼淀和废除原有防洪围堤的，由市、县人民政府责令停止违法行为，
责令事项核对
-/
def check_094012389146_47 : Rule := ⟨"违反本条例第三十一条规定，因城市建设擅自填堵原有河道沟叉、贮水湖塘洼淀和废除原有防洪围堤的", "市、县人民政府", "", .unmarked, "停止违法行为"⟩
theorem rule_094012389146_47 (e : Evidence) :
    review check_094012389146_47 e = .matched ↔ matched check_094012389146_47 e :=
  matched_iff check_094012389146_47 e
example : tests check_094012389146_47 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《丹东市草莓产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d710434620005
原文节选
第四十三条（节选）　违反本条例第二十六条第二项规定，将非丹东草莓加工的产品冒充丹东草莓产品进行销售的，由市、县（市、区）市场监督管理部门责令改正，
责令事项核对
-/
def check_b7136f5f1f43_43 : Rule := ⟨"违反本条例第二十六条第二项规定，将非丹东草莓加工的产品冒充丹东草莓产品进行销售的", "市、县（市、区）市场监督管理部门", "", .unmarked, "改正"⟩
theorem rule_b7136f5f1f43_43 (e : Evidence) :
    review check_b7136f5f1f43_43 e = .matched ↔ matched check_b7136f5f1f43_43 e :=
  matched_iff check_b7136f5f1f43_43 e
example : tests check_b7136f5f1f43_43 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
