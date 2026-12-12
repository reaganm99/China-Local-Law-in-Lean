import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《珠海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857845016d6
原文节选
第二十五条（节选）　经营者应当遵守国家价格管理规定，
同一记录办理事项核对
-/
def check_301cf70e3713_25 : Rule :=
  ⟨"经营者应当", false, .actObserve, "国家价格管理规定"⟩
theorem rule_301cf70e3713_25 (e : Evidence) :
    review check_301cf70e3713_25 e = .matched ↔ backed check_301cf70e3713_25 e :=
  matched_iff check_301cf70e3713_25 e
example : tests check_301cf70e3713_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《珠海市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7c6a426f9
原文节选
第二十四条（节选）　新建、改建、扩建和整治道路需迁移、改建地下管线的，道路建设单位应当通知有关管线产权、管理单位，
同一记录办理事项核对
-/
def check_e5f1db6603dc_24 : Rule :=
  ⟨"新建、改建、扩建和整治道路需迁移、改建地下管线的，道路建设单位应当", false, .actNotify, "有关管线产权、管理单位"⟩
theorem rule_e5f1db6603dc_24 (e : Evidence) :
    review check_e5f1db6603dc_24 e = .matched ↔ backed check_e5f1db6603dc_24 e :=
  matched_iff check_e5f1db6603dc_24 e
example : tests check_e5f1db6603dc_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《珠海市律师执业保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e30c1f220c
原文节选
第四条（节选）　律师执业必须遵守宪法和法律，
同一记录办理事项核对
-/
def check_13467acd212a_4 : Rule :=
  ⟨"律师执业必须", false, .actObserve, "宪法和法律"⟩
theorem rule_13467acd212a_4 (e : Evidence) :
    review check_13467acd212a_4 e = .matched ↔ backed check_13467acd212a_4 e :=
  matched_iff check_13467acd212a_4 e
example : tests check_13467acd212a_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《珠海市房地产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f165a49245e5
原文节选
第二十三条（节选）　房地产开发企业申请新建商品房所有权初始登记，应当提交本条例第二十二条所列文件和商品房建设项目批准文件。
同一记录办理事项核对
-/
def check_449cd5692bdf_23 : Rule :=
  ⟨"房地产开发企业申请新建商品房所有权初始登记，应当", false, .actSubmit, "本条例第二十二条所列文件和商品房建设项目批准文件"⟩
theorem rule_449cd5692bdf_23 (e : Evidence) :
    review check_449cd5692bdf_23 e = .matched ↔ backed check_449cd5692bdf_23 e :=
  matched_iff check_449cd5692bdf_23 e
example : tests check_449cd5692bdf_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .matched, .noRecord, .noRecord, .noRecord] := by rfl

/- 《珠海市房地产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f165a49245e5
原文节选
第二十四条（节选）　属于违法用地或者违章建筑，经处理并准许留用的，申请登记时应当提交有关部门作出行政处理的有关文件。
同一记录办理事项核对
-/
def check_449cd5692bdf_24 : Rule :=
  ⟨"属于违法用地或者违章建筑，经处理并准许留用的，申请登记时应当", false, .actSubmit, "有关部门作出行政处理的有关文件"⟩
theorem rule_449cd5692bdf_24 (e : Evidence) :
    review check_449cd5692bdf_24 e = .matched ↔ backed check_449cd5692bdf_24 e :=
  matched_iff check_449cd5692bdf_24 e
example : tests check_449cd5692bdf_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .matched, .noRecord, .noRecord, .noRecord] := by rfl

/- 《珠海市房地产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f165a49245e5
原文节选
第三十三条（节选）　预售商品房，商品房预售人必须申请预售登记。
同一记录办理事项核对
-/
def check_449cd5692bdf_33 : Rule :=
  ⟨"预售商品房，商品房预售人必须", false, .actApplyFor, "预售登记"⟩
theorem rule_449cd5692bdf_33 (e : Evidence) :
    review check_449cd5692bdf_33 e = .matched ↔ backed check_449cd5692bdf_33 e :=
  matched_iff check_449cd5692bdf_33 e
example : tests check_449cd5692bdf_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《珠海市服务业环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740a96264e51aa
原文节选
第十条（节选）　在有住宅使用功能的楼宇内设立产生油烟等废气污染的餐饮项目的，该楼宇必须设置经自然资源部门批准的专门烟道，
同一记录办理事项核对
-/
def check_6fe909cd165b_10 : Rule :=
  ⟨"在有住宅使用功能的楼宇内设立产生油烟等废气污染的餐饮项目的，该楼宇必须", false, .actSetUp, "经自然资源部门批准的专门烟道"⟩
theorem rule_6fe909cd165b_10 (e : Evidence) :
    review check_6fe909cd165b_10 e = .matched ↔ backed check_6fe909cd165b_10 e :=
  matched_iff check_6fe909cd165b_10 e
example : tests check_6fe909cd165b_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《珠海市防治船舶污染水域条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005c25768a4
原文节选
第五条（节选）　船舶必须配备符合有关规定的防污设备和器材，
同一记录办理事项核对
-/
def check_0624062ffdf0_5 : Rule :=
  ⟨"船舶必须", false, .actEquip, "符合有关规定的防污设备和器材"⟩
theorem rule_0624062ffdf0_5 (e : Evidence) :
    review check_0624062ffdf0_5 e = .matched ↔ backed check_0624062ffdf0_5 e :=
  matched_iff check_0624062ffdf0_5 e
example : tests check_0624062ffdf0_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
