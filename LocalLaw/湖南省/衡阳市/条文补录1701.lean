import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《衡阳市农作物秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01aa5f2c7771
原文节选
第七条（节选）　市、县（市、区）人民政府及其有关部门、乡镇人民政府、街道办事处、村（居）民委员会应当加强秸秆露天禁烧的宣传教育，
加强工作
-/
def check_d9b303518fd9_7 : Rule := ⟨"市、县（市、区）人民政府及其有关部门、乡镇人民政府、街道办事处、村（居）民委员会", .strengthen, "秸秆露天禁烧的宣传教育"⟩
theorem rule_d9b303518fd9_7 (e : Evidence) :
    review check_d9b303518fd9_7 e = .missing ↔ gap check_d9b303518fd9_7 e :=
  gap_iff check_d9b303518fd9_7 e
example : tests check_d9b303518fd9_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《衡阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a9615fcdd4495
原文节选
第十七条（节选）　历史文化街区、历史地段、历史文化名镇、历史文化名村、传统村落的保护责任人应当组织实施保护规划，
组织实施事项
-/
def check_691de0cbc7a1_17 : Rule := ⟨"历史文化街区、历史地段、历史文化名镇、历史文化名村、传统村落的保护责任人", .organizeImplement, "保护规划"⟩
theorem rule_691de0cbc7a1_17 (e : Evidence) :
    review check_691de0cbc7a1_17 e = .missing ↔ gap check_691de0cbc7a1_17 e :=
  gap_iff check_691de0cbc7a1_17 e
example : tests check_691de0cbc7a1_17 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《衡阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对市容环境卫生工作的领导，
加强工作
-/
def check_756c57fa6d76_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对市容环境卫生工作的领导"⟩
theorem rule_756c57fa6d76_4 (e : Evidence) :
    review check_756c57fa6d76_4 e = .missing ↔ gap check_756c57fa6d76_4 e :=
  gap_iff check_756c57fa6d76_4 e
example : tests check_756c57fa6d76_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《衡阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a28c8797ca3
原文节选
第七条（节选）　监理单位应当加强对施工单位扬尘污染防治设施设置和防治措施落实情况的监理，
加强工作
-/
def check_0fa6217eeb6c_7 : Rule := ⟨"监理单位", .strengthen, "对施工单位扬尘污染防治设施设置和防治措施落实情况的监理"⟩
theorem rule_0fa6217eeb6c_7 (e : Evidence) :
    review check_0fa6217eeb6c_7 e = .missing ↔ gap check_0fa6217eeb6c_7 e :=
  gap_iff check_0fa6217eeb6c_7 e
example : tests check_0fa6217eeb6c_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《衡阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3cd01aa79cb
原文节选
第二十四条（节选）　市、县（市、区）精神文明建设工作机构应当开展文明城市、文明单位、文明村镇、文明社区、文明家庭、文明校园等群众性精神文明创建活动，
开展活动
-/
def check_5c08062ae83b_24 : Rule := ⟨"市、县（市、区）精神文明建设工作机构", .conduct, "文明城市、文明单位、文明村镇、文明社区、文明家庭、文明校园等群众性精神文明创建活动"⟩
theorem rule_5c08062ae83b_24 (e : Evidence) :
    review check_5c08062ae83b_24 e = .missing ↔ gap check_5c08062ae83b_24 e :=
  gap_iff check_5c08062ae83b_24 e
example : tests check_5c08062ae83b_24 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《衡阳市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185864b3fa41acc
原文节选
第二十八条（节选）　市、县（市、区）人民政府市场监督管理主管部门应当加强对机动车停车收费行为的监督检查，
加强工作
-/
def check_6354d1eb0403_28 : Rule := ⟨"市、县（市、区）人民政府市场监督管理主管部门", .strengthen, "对机动车停车收费行为的监督检查"⟩
theorem rule_6354d1eb0403_28 (e : Evidence) :
    review check_6354d1eb0403_28 e = .missing ↔ gap check_6354d1eb0403_28 e :=
  gap_iff check_6354d1eb0403_28 e
example : tests check_6354d1eb0403_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《衡阳市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b6d8a8ab00df
原文节选
第十一条（节选）　乡（镇）人民政府、街道办事处、村（居）民委员会应当组织做好农村生活垃圾分类处置工作，
组织活动
-/
def check_5f325bef89f7_11 : Rule := ⟨"乡（镇）人民政府、街道办事处、村（居）民委员会", .organize, "做好农村生活垃圾分类处置工作"⟩
theorem rule_5f325bef89f7_11 (e : Evidence) :
    review check_5f325bef89f7_11 e = .missing ↔ gap check_5f325bef89f7_11 e :=
  gap_iff check_5f325bef89f7_11 e
example : tests check_5f325bef89f7_11 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
