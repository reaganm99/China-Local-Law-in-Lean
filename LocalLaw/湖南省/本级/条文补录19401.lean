import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《湖南省交通建设工程质量与安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b19500293062
原文节选
第二十五条（节选）　本条例所称交通建设工程，包括公路、水运工程及其附属工程的新建、改建、扩建、大中修，以及省人民政府确定的其他交通建设工程；
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_402b560b7c07_25 : Rule := ⟨"交通建设工程", "公路、水运工程及其附属工程的新建、改建、扩建、大中修，以及省人民政府确定的其他交通建设工程"⟩
def included_402b560b7c07_25 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_402b560b7c07_25.term = .yes ∧
  r.description check_402b560b7c07_25.meaning = .yes
theorem rule_402b560b7c07_25 (r : Review) (h : included_402b560b7c07_25 r) :
    assess check_402b560b7c07_25 r = .conflict ↔ r.usage check_402b560b7c07_25.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_402b560b7c07_25 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_402b560b7c07_25 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《湖南省城镇污水管网建设运行管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c46fd33116c80
原文节选
第十一条（节选）　小区排水管网是指小区污水管网和雨水管网。
条内完整释义与用语一致性
-/
def check_461b81911116_11 : Rule :=
  ⟨"小区排水管网", "小区污水管网和雨水管网"⟩
theorem rule_461b81911116_11 (e : Review) :
    assess check_461b81911116_11 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_461b81911116_11.term = .yes ∧
      ((e.description check_461b81911116_11.meaning = .yes ∧ e.usage check_461b81911116_11.term = .no) ∨
       (e.description check_461b81911116_11.meaning = .no ∧ e.usage check_461b81911116_11.term = .yes)) :=
  conflict_iff check_461b81911116_11 e
example : tests check_461b81911116_11 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《湖南省大中型水库移民条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baaea56020eeb
原文节选
第三十二条（节选）　移民后期扶持资金包括国家拨付的大中型水库移民后期扶持基金和后期扶持结余资金，大中型水库区基金以及各级财政安排的其他用于移民后期扶持的资金。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_154248f7cd84_32 : Rule := ⟨"移民后期扶持资金", "国家拨付的大中型水库移民后期扶持基金和后期扶持结余资金，大中型水库区基金以及各级财政安排的其他用于移民后期扶持的资金"⟩
def included_154248f7cd84_32 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_154248f7cd84_32.term = .yes ∧
  r.description check_154248f7cd84_32.meaning = .yes
theorem rule_154248f7cd84_32 (r : Review) (h : included_154248f7cd84_32 r) :
    assess check_154248f7cd84_32 r = .conflict ↔ r.usage check_154248f7cd84_32.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_154248f7cd84_32 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_154248f7cd84_32 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《湖南省实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017688d923850828
原文节选
第二十九条（节选）　本办法所称公共文化设施包括图书馆（室）、博物馆、文化馆（站）、群众艺术馆、美术馆、科技馆、纪念馆、艺术表演场馆、非物质文化遗产保护利用场所、体育场馆、工人文化宫、青少年宫、青年之家、妇女儿童活动中心、老年人活动中心、基层综合性文化服务中心、农家（职工）书屋、城市书店（书吧）、公共阅报栏（屏）、影院、流动放映设施、广播电视播出传输覆盖设施、公共数字文化服务点等。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_09ac27ab7732_29 : Rule := ⟨"公共文化设施", "图书馆（室）、博物馆、文化馆（站）、群众艺术馆、美术馆、科技馆、纪念馆、艺术表演场馆、非物质文化遗产保护利用场所、体育场馆、工人文化宫、青少年宫、青年之家、妇女儿童活动中心、老年人活动中心、基层综合性文化服务中心、农家（职工）书屋、城市书店（书吧）、公共阅报栏（屏）、影院、流动放映设施、广播电视播出传输覆盖设施、公共数字文化服务点等"⟩
def included_09ac27ab7732_29 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_09ac27ab7732_29.term = .yes ∧
  r.description check_09ac27ab7732_29.meaning = .yes
theorem rule_09ac27ab7732_29 (r : Review) (h : included_09ac27ab7732_29 r) :
    assess check_09ac27ab7732_29 r = .conflict ↔ r.usage check_09ac27ab7732_29.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_09ac27ab7732_29 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_09ac27ab7732_29 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《湖南省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785804836476f3
原文节选
第四十五条（节选）　本条例所称采砂机具，包括采砂水上浮动设施、挖掘机械、吊杆机械、分离机械等与采运砂石相关的机械和工具。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_21f949f58c39_45 : Rule := ⟨"采砂机具", "采砂水上浮动设施、挖掘机械、吊杆机械、分离机械等与采运砂石相关的机械和工具"⟩
def included_21f949f58c39_45 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_21f949f58c39_45.term = .yes ∧
  r.description check_21f949f58c39_45.meaning = .yes
theorem rule_21f949f58c39_45 (r : Review) (h : included_21f949f58c39_45 r) :
    assess check_21f949f58c39_45 r = .conflict ↔ r.usage check_21f949f58c39_45.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_21f949f58c39_45 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_21f949f58c39_45 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
