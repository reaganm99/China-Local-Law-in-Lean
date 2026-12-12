import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《威海市传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a166bef18f4dc4
原文节选
第七条（节选）　市、区（县级市）人民政府及其有关部门应当组织开展传统村落保护传承利用的宣传教育活动，
组织开展活动
-/
def check_820066c043cf_7 : Rule := ⟨"市、区（县级市）人民政府及其有关部门", .organizeConduct, "传统村落保护传承利用的宣传教育活动"⟩
theorem rule_820066c043cf_7 (e : Evidence) :
    review check_820066c043cf_7 e = .missing ↔ gap check_820066c043cf_7 e :=
  gap_iff check_820066c043cf_7 e
example : tests check_820066c043cf_7 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《威海市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0a6d0f1175
原文节选
第十三条（节选）　提供涉外公共服务的部门、单位应当加强工作人员的外语和外事礼仪培训。
加强工作
-/
def check_7ab13944d29f_13 : Rule := ⟨"提供涉外公共服务的部门、单位", .strengthen, "工作人员的外语和外事礼仪培训"⟩
theorem rule_7ab13944d29f_13 (e : Evidence) :
    review check_7ab13944d29f_13 e = .missing ↔ gap check_7ab13944d29f_13 e :=
  gap_iff check_7ab13944d29f_13 e
example : tests check_7ab13944d29f_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《威海市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0a6d0f1175
原文节选
第十八条（节选）　市、区（县级市）人民政府应当加强国际友好城市和国际友好合作关系城市建设，
加强工作
-/
def check_7ab13944d29f_18 : Rule := ⟨"市、区（县级市）人民政府", .strengthen, "国际友好城市和国际友好合作关系城市建设"⟩
theorem rule_7ab13944d29f_18 (e : Evidence) :
    review check_7ab13944d29f_18 e = .missing ↔ gap check_7ab13944d29f_18 e :=
  gap_iff check_7ab13944d29f_18 e
example : tests check_7ab13944d29f_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《威海市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b7ef611f3bea
原文节选
第四条（节选）　市、区（县级市）人民政府应当加强对山体保护工作的组织领导，
加强工作
-/
def check_59c3e7be575d_4 : Rule := ⟨"市、区（县级市）人民政府", .strengthen, "对山体保护工作的组织领导"⟩
theorem rule_59c3e7be575d_4 (e : Evidence) :
    review check_59c3e7be575d_4 e = .missing ↔ gap check_59c3e7be575d_4 e :=
  gap_iff check_59c3e7be575d_4 e
example : tests check_59c3e7be575d_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《威海市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b7ef611f3bea
原文节选
第八条（节选）　市、区（县级市）人民政府应当组织开展山体保护宣传教育活动，
组织开展活动
-/
def check_59c3e7be575d_8 : Rule := ⟨"市、区（县级市）人民政府", .organizeConduct, "山体保护宣传教育活动"⟩
theorem rule_59c3e7be575d_8 (e : Evidence) :
    review check_59c3e7be575d_8 e = .missing ↔ gap check_59c3e7be575d_8 e :=
  gap_iff check_59c3e7be575d_8 e
example : tests check_59c3e7be575d_8 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《威海市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c7dc6cc50bed
原文节选
第三十五条（节选）　市、区（县级市）人民政府和有关部门应当加强公共图书馆、流动图书馆和公共阅报栏（屏）等全民阅读设施建设，
加强工作
-/
def check_7605d4e0e6dc_35 : Rule := ⟨"市、区（县级市）人民政府和有关部门", .strengthen, "公共图书馆、流动图书馆和公共阅报栏（屏）等全民阅读设施建设"⟩
theorem rule_7605d4e0e6dc_35 (e : Evidence) :
    review check_7605d4e0e6dc_35 e = .missing ↔ gap check_7605d4e0e6dc_35 e :=
  gap_iff check_7605d4e0e6dc_35 e
example : tests check_7605d4e0e6dc_35 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《威海市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c7dc6cc50bed
原文节选
第四十二条（节选）　市、区（县级市）精神文明建设工作机构应当开展社会文明程度指数测评工作，
开展活动
-/
def check_7605d4e0e6dc_42 : Rule := ⟨"市、区（县级市）精神文明建设工作机构", .conduct, "社会文明程度指数测评工作"⟩
theorem rule_7605d4e0e6dc_42 (e : Evidence) :
    review check_7605d4e0e6dc_42 e = .missing ↔ gap check_7605d4e0e6dc_42 e :=
  gap_iff check_7605d4e0e6dc_42 e
example : tests check_7605d4e0e6dc_42 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《威海市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c7dc6cc50bed
原文节选
第五十三条（节选）　工商、质量技术监督、食品药品监督管理、物价、商务、旅游等部门应当加强合法、诚信经营宣传，
加强工作
-/
def check_7605d4e0e6dc_53 : Rule := ⟨"工商、质量技术监督、食品药品监督管理、物价、商务、旅游等部门", .strengthen, "合法、诚信经营宣传"⟩
theorem rule_7605d4e0e6dc_53 (e : Evidence) :
    review check_7605d4e0e6dc_53 e = .missing ↔ gap check_7605d4e0e6dc_53 e :=
  gap_iff check_7605d4e0e6dc_53 e
example : tests check_7605d4e0e6dc_53 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《威海市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024047df768ce
原文节选
第八条（节选）　市、区（县级市）人民政府应当加强海岸带保护的科学研究和先进技术的推广应用工作，
加强工作
-/
def check_329ec2c4b1d8_8 : Rule := ⟨"市、区（县级市）人民政府", .strengthen, "海岸带保护的科学研究和先进技术的推广应用工作"⟩
theorem rule_329ec2c4b1d8_8 (e : Evidence) :
    review check_329ec2c4b1d8_8 e = .missing ↔ gap check_329ec2c4b1d8_8 e :=
  gap_iff check_329ec2c4b1d8_8 e
example : tests check_329ec2c4b1d8_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《威海市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d725a00a6b
原文节选
第四条（节选）　市、区（县级市）人民政府应当加强对海洋牧场发展的组织领导，
加强工作
-/
def check_d5cae19aab85_4 : Rule := ⟨"市、区（县级市）人民政府", .strengthen, "对海洋牧场发展的组织领导"⟩
theorem rule_d5cae19aab85_4 (e : Evidence) :
    review check_d5cae19aab85_4 e = .missing ↔ gap check_d5cae19aab85_4 e :=
  gap_iff check_d5cae19aab85_4 e
example : tests check_d5cae19aab85_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《威海市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d725a00a6b
原文节选
第十一条（节选）　市、区（县级市）人民政府及相关单位应当加强海洋牧场管理的科学研究和先进技术的推广应用，
加强工作
-/
def check_d5cae19aab85_11 : Rule := ⟨"市、区（县级市）人民政府及相关单位", .strengthen, "海洋牧场管理的科学研究和先进技术的推广应用"⟩
theorem rule_d5cae19aab85_11 (e : Evidence) :
    review check_d5cae19aab85_11 e = .missing ↔ gap check_d5cae19aab85_11 e :=
  gap_iff check_d5cae19aab85_11 e
example : tests check_d5cae19aab85_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《威海市温泉资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3580269232e3
原文节选
第五条（节选）　市、区（县级市）人民政府应当加强对辖区内温泉资源保护利用工作的组织领导，
加强工作
-/
def check_5aebaae81f5b_5 : Rule := ⟨"市、区（县级市）人民政府", .strengthen, "对辖区内温泉资源保护利用工作的组织领导"⟩
theorem rule_5aebaae81f5b_5 (e : Evidence) :
    review check_5aebaae81f5b_5 e = .missing ↔ gap check_5aebaae81f5b_5 e :=
  gap_iff check_5aebaae81f5b_5 e
example : tests check_5aebaae81f5b_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第四条（节选）　市、区（县级市）人民政府应当加强对精致城市建设的领导，
加强工作
-/
def check_a351da003a05_4 : Rule := ⟨"市、区（县级市）人民政府", .strengthen, "对精致城市建设的领导"⟩
theorem rule_a351da003a05_4 (e : Evidence) :
    review check_a351da003a05_4 e = .missing ↔ gap check_a351da003a05_4 e :=
  gap_iff check_a351da003a05_4 e
example : tests check_a351da003a05_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第五十七条（节选）　建设单位和施工单位应当加强对施工现场的管理，
加强工作
-/
def check_a351da003a05_57 : Rule := ⟨"建设单位和施工单位", .strengthen, "对施工现场的管理"⟩
theorem rule_a351da003a05_57 (e : Evidence) :
    review check_a351da003a05_57 e = .missing ↔ gap check_a351da003a05_57 e :=
  gap_iff check_a351da003a05_57 e
example : tests check_a351da003a05_57 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《威海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a10452e5453ce
原文节选
第四十条（节选）　市、区（县级市）人民政府应当加强节水资金保障，
加强工作
-/
def check_96c2df1d4fe3_40 : Rule := ⟨"市、区（县级市）人民政府", .strengthen, "节水资金保障"⟩
theorem rule_96c2df1d4fe3_40 (e : Evidence) :
    review check_96c2df1d4fe3_40 e = .missing ↔ gap check_96c2df1d4fe3_40 e :=
  gap_iff check_96c2df1d4fe3_40 e
example : tests check_96c2df1d4fe3_40 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《威海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a10452e5453ce
原文节选
第四十四条（节选）　市、区（县级市）市场监督管理部门应当加强用水计量的监督管理工作，
加强工作
-/
def check_96c2df1d4fe3_44 : Rule := ⟨"市、区（县级市）市场监督管理部门", .strengthen, "用水计量的监督管理工作"⟩
theorem rule_96c2df1d4fe3_44 (e : Evidence) :
    review check_96c2df1d4fe3_44 e = .missing ↔ gap check_96c2df1d4fe3_44 e :=
  gap_iff check_96c2df1d4fe3_44 e
example : tests check_96c2df1d4fe3_44 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《威海市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a024073fc05fb7
原文节选
第二十五条（节选）　市、区（县级市）人民政府林业主管部门应当加强饮用水水源保护区和准保护区内水源涵养林、护岸林的建设管理，
加强工作
-/
def check_ccbaa8488601_25 : Rule := ⟨"市、区（县级市）人民政府林业主管部门", .strengthen, "饮用水水源保护区和准保护区内水源涵养林、护岸林的建设管理"⟩
theorem rule_ccbaa8488601_25 (e : Evidence) :
    review check_ccbaa8488601_25 e = .missing ↔ gap check_ccbaa8488601_25 e :=
  gap_iff check_ccbaa8488601_25 e
example : tests check_ccbaa8488601_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
