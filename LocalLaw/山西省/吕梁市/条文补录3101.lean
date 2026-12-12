import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《吕梁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940751a32b28d8
原文节选
第十七条（节选）　必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_d5f91d80b5c7_17 : Rule := ⟨"必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_d5f91d80b5c7_17 (e : Evidence) (c : Claim) :
    review check_d5f91d80b5c7_17 e c = .supported ↔ supported check_d5f91d80b5c7_17 e c :=
  supported_iff check_d5f91d80b5c7_17 e c
example : tests check_d5f91d80b5c7_17 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文节选
第二十九条（节选）　物业承接查验可以邀请业主代表、街道办事处、乡镇人民政府或者物业管理行政主管部门参加。
可选委托、授权及邀请
-/
def check_704841aea4cf_29 : Rule := ⟨"物业承接查验", none, none, .entrust, "邀请", "业主代表、街道办事处、乡镇人民政府或者物业管理行政主管部门参加"⟩
theorem rule_704841aea4cf_29 (e : Evidence) (c : Claim) :
    review check_704841aea4cf_29 e c = .supported ↔ supported check_704841aea4cf_29 e c :=
  supported_iff check_704841aea4cf_29 e c
example : tests check_704841aea4cf_29 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吕梁市停车条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860afb14fd391a
原文节选
第十三条（节选）　居住小区内规划的车位、车库不能满足业主停车需求的，在不影响道路通行、消防安全和不损坏绿化等前提下，依法经业主大会同意，可以利用业主共有的道路和其他场地设置临时停车泊位。
可选办理方式
-/
def check_c0ab153d938a_13 : Rule := ⟨"居住小区内规划的车位、车库不能满足业主停车需求的，在不影响道路通行、消防安全和不损坏绿化等前提下，依法经业主大会同意，", none, none, .method, "利用", "业主共有的道路和其他场地设置临时停车泊位"⟩
theorem rule_c0ab153d938a_13 (e : Evidence) (c : Claim) :
    review check_c0ab153d938a_13 e c = .supported ↔ supported check_c0ab153d938a_13 e c :=
  supported_iff check_c0ab153d938a_13 e c
example : tests check_c0ab153d938a_13 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吕梁市停车条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860afb14fd391a
原文节选
第二十条（节选）　鼓励建设集约化、智能化的立体停车设施，建设单位可以按照国家、省和本市有关规定享受优惠政策。
可选办理方式
-/
def check_c0ab153d938a_20 : Rule := ⟨"鼓励建设集约化、智能化的立体停车设施，建设单位", none, some "按照国家、省和本市有关规定", .method, "享受", "优惠政策"⟩
theorem rule_c0ab153d938a_20 (e : Evidence) (c : Claim) :
    review check_c0ab153d938a_20 e c = .supported ↔ supported check_c0ab153d938a_20 e c :=
  supported_iff check_c0ab153d938a_20 e c
example : tests check_c0ab153d938a_20 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吕梁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e
原文节选
第四十条（节选）　对不文明行为引起的纠纷，乡（镇）人民政府、街道办事处或者人民调解委员会可以依法进行调解。
可选办理方式
-/
def check_bc072e6bf9dd_40 : Rule := ⟨"对不文明行为引起的纠纷，乡（镇）人民政府、街道办事处或者人民调解委员会", none, some "依法", .method, "进行", "调解"⟩
theorem rule_bc072e6bf9dd_40 (e : Evidence) (c : Claim) :
    review check_bc072e6bf9dd_40 e c = .supported ↔ supported check_bc072e6bf9dd_40 e c :=
  supported_iff check_bc072e6bf9dd_40 e c
example : tests check_bc072e6bf9dd_40 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吕梁市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb
原文节选
第十六条（节选）　市、县（市、区）人民政府可以根据气候变化情况决定提前或者延长供热，
可选决策程序
-/
def check_a3c4bd92e616_16 : Rule := ⟨"市、县（市、区）人民政府", none, some "根据气候变化情况", .decision, "决定", "提前或者延长供热"⟩
theorem rule_a3c4bd92e616_16 (e : Evidence) (c : Claim) :
    review check_a3c4bd92e616_16 e c = .supported ↔ supported check_a3c4bd92e616_16 e c :=
  supported_iff check_a3c4bd92e616_16 e c
example : tests check_a3c4bd92e616_16 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吕梁市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb
原文节选
第三十四条（节选）　供用热双方对供热面积核定和热计量装置准确度有异议的，可以委托检测检定机构进行认定，
可选委托、授权及邀请
-/
def check_a3c4bd92e616_34 : Rule := ⟨"供用热双方对供热面积核定和热计量装置准确度有异议的，", none, none, .entrust, "委托", "检测检定机构进行认定"⟩
theorem rule_a3c4bd92e616_34 (e : Evidence) (c : Claim) :
    review check_a3c4bd92e616_34 e c = .supported ↔ supported check_a3c4bd92e616_34 e c :=
  supported_iff check_a3c4bd92e616_34 e c
example : tests check_a3c4bd92e616_34 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
