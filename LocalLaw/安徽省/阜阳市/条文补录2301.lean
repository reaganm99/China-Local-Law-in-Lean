import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《阜阳市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085512b852e5e
原文节选
第八条（节选）　市、县（市、区）水行政主管部门应当会同有关部门，编制地下水保护和利用规划，报同级人民政府批准，并报上一级水行政主管部门备案。
并列行为核对
-/
def check_399ec06182be_8 : Rule := ⟨"市、县（市、区）水行政主管部门", "会同有关部门，编制地下水保护和利用规划，报同级人民政府批准", .none, "报上一级水行政主管部门备案"⟩
theorem rule_399ec06182be_8 (e : Evidence) :
    review check_399ec06182be_8 e = .met ↔ fulfilled check_399ec06182be_8 e :=
  met_iff check_399ec06182be_8 e
example : tests check_399ec06182be_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《阜阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551b85e2e61
原文节选
第三十二条（节选）　竣工后，建设单位应当依法组织竣工验收，并在竣工验收后三个月内，
并列行为核对
-/
def check_9747cfaed074_32 : Rule := ⟨"竣工后，建设单位", "依法组织竣工验收", .none, "在竣工验收后三个月内"⟩
theorem rule_9747cfaed074_32 (e : Evidence) :
    review check_9747cfaed074_32 e = .met ↔ fulfilled check_9747cfaed074_32 e :=
  met_iff check_9747cfaed074_32 e
example : tests check_9747cfaed074_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《阜阳市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d67ee7501b3
原文节选
第十条（节选）　新安装的电梯，建设单位应当在交付使用前完成电梯轿厢的通信网络覆盖，并在电梯机房内安装满足电梯安全运行需要的空气温度调节器；
并列行为核对
-/
def check_c3bd49e4f748_10 : Rule := ⟨"新安装的电梯，建设单位", "在交付使用前完成电梯轿厢的通信网络覆盖", .none, "在电梯机房内安装满足电梯安全运行需要的空气温度调节器"⟩
theorem rule_c3bd49e4f748_10 (e : Evidence) :
    review check_c3bd49e4f748_10 e = .met ↔ fulfilled check_c3bd49e4f748_10 e :=
  met_iff check_c3bd49e4f748_10 e
example : tests check_c3bd49e4f748_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《阜阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba07154594c36
原文节选
第十条（节选）　确定对非物质文化遗产实行区域性整体保护，应当尊重当地居民的意愿，并保护属于非物质文化遗产组成部分的实物和场所，
并列行为核对
-/
def check_32ac79206290_10 : Rule := ⟨"确定对非物质文化遗产实行区域性整体保护，", "尊重当地居民的意愿", .none, "保护属于非物质文化遗产组成部分的实物和场所"⟩
theorem rule_32ac79206290_10 (e : Evidence) :
    review check_32ac79206290_10 e = .met ↔ fulfilled check_32ac79206290_10 e :=
  met_iff check_32ac79206290_10 e
example : tests check_32ac79206290_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
