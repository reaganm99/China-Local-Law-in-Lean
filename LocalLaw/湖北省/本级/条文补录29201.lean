import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《湖北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9f1a6bf4b6c
原文节选
第四十六条（节选）　常委会会议表决
机关与会议行为对应
-/
def check_38997af1f283_46 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "常委会" && phase == "会议表决" && sameMatter && scope && onRecord == some true
theorem rule_38997af1f283_46 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_38997af1f283_46 who act same scope status = true ↔ who = "常委会" ∧ act = "会议表决" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_38997af1f283_46, and_assoc]
example : check_38997af1f283_46 "常委会" "会议表决" true true (some true) = true := by decide
example : check_38997af1f283_46 "常委会" "会议表决" true true (some false) = false := by decide
example : check_38997af1f283_46 "常委会" "会议表决" true true none = false := by decide
example : check_38997af1f283_46 "另一机关" "会议表决" true true (some true) = false := by decide
example : check_38997af1f283_46 "常委会" "另一环节" true true (some true) = false := by decide

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第三十五条（节选）　经主席团会议通过
经指定机关办理的程序前提
-/
def check_84590a6880d3_35 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "主席团会议" && phase == "通过" && sameMatter && scope && onRecord == some true
theorem rule_84590a6880d3_35 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_84590a6880d3_35 who act same scope status = true ↔ who = "主席团会议" ∧ act = "通过" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_84590a6880d3_35, and_assoc]
example : check_84590a6880d3_35 "主席团会议" "通过" true true (some true) = true := by decide
example : check_84590a6880d3_35 "主席团会议" "通过" true true (some false) = false := by decide
example : check_84590a6880d3_35 "主席团会议" "通过" true true none = false := by decide
example : check_84590a6880d3_35 "另一机关" "通过" true true (some true) = false := by decide
example : check_84590a6880d3_35 "主席团会议" "另一环节" true true (some true) = false := by decide

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第三十九条（节选）　经主席团会议通过
经指定机关办理的程序前提
-/
def check_84590a6880d3_39 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "主席团会议" && phase == "通过" && sameMatter && scope && onRecord == some true
theorem rule_84590a6880d3_39 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_84590a6880d3_39 who act same scope status = true ↔ who = "主席团会议" ∧ act = "通过" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_84590a6880d3_39, and_assoc]
example : check_84590a6880d3_39 "主席团会议" "通过" true true (some true) = true := by decide
example : check_84590a6880d3_39 "主席团会议" "通过" true true (some false) = false := by decide
example : check_84590a6880d3_39 "主席团会议" "通过" true true none = false := by decide
example : check_84590a6880d3_39 "另一机关" "通过" true true (some true) = false := by decide
example : check_84590a6880d3_39 "主席团会议" "另一环节" true true (some true) = false := by decide

/- 《湖北省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb148bd8260fb
原文节选
第十条（节选）　经营管理机构登记
经指定机关办理的程序前提
-/
def check_bf2ee9bb75b2_10 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "营管理机构" && phase == "登记" && sameMatter && scope && onRecord == some true
theorem rule_bf2ee9bb75b2_10 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_bf2ee9bb75b2_10 who act same scope status = true ↔ who = "营管理机构" ∧ act = "登记" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_bf2ee9bb75b2_10, and_assoc]
example : check_bf2ee9bb75b2_10 "营管理机构" "登记" true true (some true) = true := by decide
example : check_bf2ee9bb75b2_10 "营管理机构" "登记" true true (some false) = false := by decide
example : check_bf2ee9bb75b2_10 "营管理机构" "登记" true true none = false := by decide
example : check_bf2ee9bb75b2_10 "另一机关" "登记" true true (some true) = false := by decide
example : check_bf2ee9bb75b2_10 "营管理机构" "另一环节" true true (some true) = false := by decide

/- 《湖北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a5dcb46cf05b7
原文节选
第二十六条（节选）　人民法院依法受理
机关与会议行为对应
-/
def check_6a402c77fa88_26 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "人民法院" && phase == "依法受理" && sameMatter && scope && onRecord == some true
theorem rule_6a402c77fa88_26 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_6a402c77fa88_26 who act same scope status = true ↔ who = "人民法院" ∧ act = "依法受理" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_6a402c77fa88_26, and_assoc]
example : check_6a402c77fa88_26 "人民法院" "依法受理" true true (some true) = true := by decide
example : check_6a402c77fa88_26 "人民法院" "依法受理" true true (some false) = false := by decide
example : check_6a402c77fa88_26 "人民法院" "依法受理" true true none = false := by decide
example : check_6a402c77fa88_26 "另一机关" "依法受理" true true (some true) = false := by decide
example : check_6a402c77fa88_26 "人民法院" "另一环节" true true (some true) = false := by decide

/- 《湖北省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891409d47ea
原文节选
第十七条（节选）　人大常委会讨论
机关与会议行为对应
-/
def check_0944aa481ec4_17 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "人大常委会" && phase == "讨论" && sameMatter && scope && onRecord == some true
theorem rule_0944aa481ec4_17 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_0944aa481ec4_17 who act same scope status = true ↔ who = "人大常委会" ∧ act = "讨论" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_0944aa481ec4_17, and_assoc]
example : check_0944aa481ec4_17 "人大常委会" "讨论" true true (some true) = true := by decide
example : check_0944aa481ec4_17 "人大常委会" "讨论" true true (some false) = false := by decide
example : check_0944aa481ec4_17 "人大常委会" "讨论" true true none = false := by decide
example : check_0944aa481ec4_17 "另一机关" "讨论" true true (some true) = false := by decide
example : check_0944aa481ec4_17 "人大常委会" "另一环节" true true (some true) = false := by decide

/- 《湖北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128692a9927cc
原文节选
第四十一条（节选）　常务委员会组成人员提出
机关与会议行为对应
-/
def check_7398f4c8ec8c_41 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "常务委员会组成人员" && phase == "提出" && sameMatter && scope && onRecord == some true
theorem rule_7398f4c8ec8c_41 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_7398f4c8ec8c_41 who act same scope status = true ↔ who = "常务委员会组成人员" ∧ act = "提出" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_7398f4c8ec8c_41, and_assoc]
example : check_7398f4c8ec8c_41 "常务委员会组成人员" "提出" true true (some true) = true := by decide
example : check_7398f4c8ec8c_41 "常务委员会组成人员" "提出" true true (some false) = false := by decide
example : check_7398f4c8ec8c_41 "常务委员会组成人员" "提出" true true none = false := by decide
example : check_7398f4c8ec8c_41 "另一机关" "提出" true true (some true) = false := by decide
example : check_7398f4c8ec8c_41 "常务委员会组成人员" "另一环节" true true (some true) = false := by decide

/- 《湖北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb271854f0a56
原文节选
第九条（节选）　报乡级人民政府批准
报请办理环节与受文机关
-/
def check_d83a689ed2cf_9 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "乡级人民政府" && phase == "报送批准" && sameMatter && scope && onRecord == some true
theorem rule_d83a689ed2cf_9 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_d83a689ed2cf_9 who act same scope status = true ↔ who = "乡级人民政府" ∧ act = "报送批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_d83a689ed2cf_9, and_assoc]
example : check_d83a689ed2cf_9 "乡级人民政府" "报送批准" true true (some true) = true := by decide
example : check_d83a689ed2cf_9 "乡级人民政府" "报送批准" true true (some false) = false := by decide
example : check_d83a689ed2cf_9 "乡级人民政府" "报送批准" true true none = false := by decide
example : check_d83a689ed2cf_9 "另一机关" "报送批准" true true (some true) = false := by decide
example : check_d83a689ed2cf_9 "乡级人民政府" "另一环节" true true (some true) = false := by decide

/- 《湖北省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181610f0d90021b
原文节选
第十七条（节选）　向当地卫生健康主管部门报告
向特定机关报告或申请
-/
def check_55aa4e3a1c75_17 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "当地卫生健康主管部门" && phase == "报告" && sameMatter && scope && onRecord == some true
theorem rule_55aa4e3a1c75_17 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_55aa4e3a1c75_17 who act same scope status = true ↔ who = "当地卫生健康主管部门" ∧ act = "报告" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_55aa4e3a1c75_17, and_assoc]
example : check_55aa4e3a1c75_17 "当地卫生健康主管部门" "报告" true true (some true) = true := by decide
example : check_55aa4e3a1c75_17 "当地卫生健康主管部门" "报告" true true (some false) = false := by decide
example : check_55aa4e3a1c75_17 "当地卫生健康主管部门" "报告" true true none = false := by decide
example : check_55aa4e3a1c75_17 "另一机关" "报告" true true (some true) = false := by decide
example : check_55aa4e3a1c75_17 "当地卫生健康主管部门" "另一环节" true true (some true) = false := by decide

/- 《湖北省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a8133290d
原文节选
第二十六条（节选）　由省人民政府制定
明示办理机关与程序步骤
-/
def check_0cb718d21210_26 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府" && phase == "制定" && sameMatter && scope && onRecord == some true
theorem rule_0cb718d21210_26 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_0cb718d21210_26 who act same scope status = true ↔ who = "省人民政府" ∧ act = "制定" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_0cb718d21210_26, and_assoc]
example : check_0cb718d21210_26 "省人民政府" "制定" true true (some true) = true := by decide
example : check_0cb718d21210_26 "省人民政府" "制定" true true (some false) = false := by decide
example : check_0cb718d21210_26 "省人民政府" "制定" true true none = false := by decide
example : check_0cb718d21210_26 "另一机关" "制定" true true (some true) = false := by decide
example : check_0cb718d21210_26 "省人民政府" "另一环节" true true (some true) = false := by decide

/- 《湖北省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816122854802d6
原文节选
第二十条（节选）　经省科学技术行政部门批准
经指定机关办理的程序前提
-/
def check_2128ffcf33db_20 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省科学技术行政部门" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_2128ffcf33db_20 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_2128ffcf33db_20 who act same scope status = true ↔ who = "省科学技术行政部门" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_2128ffcf33db_20, and_assoc]
example : check_2128ffcf33db_20 "省科学技术行政部门" "批准" true true (some true) = true := by decide
example : check_2128ffcf33db_20 "省科学技术行政部门" "批准" true true (some false) = false := by decide
example : check_2128ffcf33db_20 "省科学技术行政部门" "批准" true true none = false := by decide
example : check_2128ffcf33db_20 "另一机关" "批准" true true (some true) = false := by decide
example : check_2128ffcf33db_20 "省科学技术行政部门" "另一环节" true true (some true) = false := by decide

/- 《湖北省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869dad2286e
原文节选
第二十一条（节选）　经资源综合利用行政主管部门和建设行政主管部门审核
经指定机关办理的程序前提
-/
def check_1e422418cc69_21 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "资源综合利用行政主管部门和建设行政主管部门" && phase == "审核" && sameMatter && scope && onRecord == some true
theorem rule_1e422418cc69_21 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_1e422418cc69_21 who act same scope status = true ↔ who = "资源综合利用行政主管部门和建设行政主管部门" ∧ act = "审核" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_1e422418cc69_21, and_assoc]
example : check_1e422418cc69_21 "资源综合利用行政主管部门和建设行政主管部门" "审核" true true (some true) = true := by decide
example : check_1e422418cc69_21 "资源综合利用行政主管部门和建设行政主管部门" "审核" true true (some false) = false := by decide
example : check_1e422418cc69_21 "资源综合利用行政主管部门和建设行政主管部门" "审核" true true none = false := by decide
example : check_1e422418cc69_21 "另一机关" "审核" true true (some true) = false := by decide
example : check_1e422418cc69_21 "资源综合利用行政主管部门和建设行政主管部门" "另一环节" true true (some true) = false := by decide

/- 《湖北省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869dad2286e
原文节选
第二十三条（节选）　经资源综合利用行政主管部门和交通行政主管部门批准
经指定机关办理的程序前提
-/
def check_1e422418cc69_23 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "资源综合利用行政主管部门和交通行政主管部门" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_1e422418cc69_23 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_1e422418cc69_23 who act same scope status = true ↔ who = "资源综合利用行政主管部门和交通行政主管部门" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_1e422418cc69_23, and_assoc]
example : check_1e422418cc69_23 "资源综合利用行政主管部门和交通行政主管部门" "批准" true true (some true) = true := by decide
example : check_1e422418cc69_23 "资源综合利用行政主管部门和交通行政主管部门" "批准" true true (some false) = false := by decide
example : check_1e422418cc69_23 "资源综合利用行政主管部门和交通行政主管部门" "批准" true true none = false := by decide
example : check_1e422418cc69_23 "另一机关" "批准" true true (some true) = false := by decide
example : check_1e422418cc69_23 "资源综合利用行政主管部门和交通行政主管部门" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
