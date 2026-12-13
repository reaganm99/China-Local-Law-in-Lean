import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《青海省地方病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ecf344f29
原文节选
第三十五条（节选）　违反本条例第十二条规定非法猎捕旱獭的，由县级以上卫生行政管理部门责令停止违法行为，
责令停止事项核对
-/
def check_1a5f89e11c3b_35 : Rule :=
  ⟨"违反本条例第十二条规定非法猎捕旱獭的", "县级以上卫生行政管理部门", "停止违法行为", .unspecified⟩
theorem rule_1a5f89e11c3b_35 (e : Evidence) :
    review check_1a5f89e11c3b_35 e = .matched ↔ confirmed check_1a5f89e11c3b_35 e :=
  matched_iff check_1a5f89e11c3b_35 e
example : tests check_1a5f89e11c3b_35 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《青海省地方病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ecf344f29
原文节选
第三十七条（节选）　违反本条例第十八条规定，生产、运输、销售食用非碘盐或者不合格碘盐的，由县级以上人民政府盐业主管机构或者卫生行政管理部门责令停止违法行为，
责令停止事项核对
-/
def check_1a5f89e11c3b_37 : Rule :=
  ⟨"违反本条例第十八条规定，生产、运输、销售食用非碘盐或者不合格碘盐的", "县级以上人民政府盐业主管机构或者卫生行政管理部门", "停止违法行为", .unspecified⟩
theorem rule_1a5f89e11c3b_37 (e : Evidence) :
    review check_1a5f89e11c3b_37 e = .matched ↔ confirmed check_1a5f89e11c3b_37 e :=
  matched_iff check_1a5f89e11c3b_37 e
example : tests check_1a5f89e11c3b_37 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《青海省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741000aedc583b
原文节选
第三十三条（节选）　违反本办法规定，在水土保持方案确定的专门存放地以外的区域倾倒砂、石、土、矸石、尾矿、废渣等的，由县级以上人民政府水行政主管部门责令停止违法行为，
责令停止事项核对
-/
def check_c2d07e3a94ca_33 : Rule :=
  ⟨"违反本办法规定，在水土保持方案确定的专门存放地以外的区域倾倒砂、石、土、矸石、尾矿、废渣等的", "县级以上人民政府水行政主管部门", "停止违法行为", .unspecified⟩
theorem rule_c2d07e3a94ca_33 (e : Evidence) :
    review check_c2d07e3a94ca_33 e = .matched ↔ confirmed check_c2d07e3a94ca_33 e :=
  matched_iff check_c2d07e3a94ca_33 e
example : tests check_c2d07e3a94ca_33 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《青海省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d87cfbd0273b1
原文节选
第三十八条（节选）　矿山建设工程的安全设施未经验收或者验收不合格擅自投入生产的，由安全生产监督管理部门会同矿山企业的主管部门责令停止生产，
责令停止事项核对
-/
def check_92ee84967417_38 : Rule :=
  ⟨"矿山建设工程的安全设施未经验收或者验收不合格擅自投入生产的", "安全生产监督管理部门会同矿山企业的主管部门", "停止生产", .unspecified⟩
theorem rule_92ee84967417_38 (e : Evidence) :
    review check_92ee84967417_38 e = .matched ↔ confirmed check_92ee84967417_38 e :=
  matched_iff check_92ee84967417_38 e
example : tests check_92ee84967417_38 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《青海省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197779f03c5533b
原文节选
第五十四条（节选）　社会组织及其工作人员侵害未成年人合法权益或者不履行保护未成年人相关义务的，由有关部门责令改正；
责令改正事项核对
-/
def check_d6fcc620bbf9_54 : Rule :=
  ⟨"社会组织及其工作人员侵害未成年人合法权益或者不履行保护未成年人相关义务的", "有关部门", "改正", .unspecified⟩
theorem rule_d6fcc620bbf9_54 (e : Evidence) :
    review check_d6fcc620bbf9_54 e = .matched ↔ confirmed check_d6fcc620bbf9_54 e :=
  matched_iff check_d6fcc620bbf9_54 e
example : tests check_d6fcc620bbf9_54 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
