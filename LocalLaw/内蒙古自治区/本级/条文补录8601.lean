import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《内蒙古自治区农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cc1059c499b
原文节选
第二十八条（节选）　销售的种子应当加工、分级、包装。但是不能加工、包装的除外。
义务事项明示除外核对
-/
def check_f5708e579131_28 : Rule :=
  ⟨"销售的种子", .duty, "加工、分级、包装", "不能加工、包装的"⟩
theorem rule_f5708e579131_28 (e : Evidence) :
    (review check_f5708e579131_28 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_f5708e579131_28.exception = .yes) ∧
    (review check_f5708e579131_28 e = ordinary check_f5708e579131_28.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_f5708e579131_28.exception = .no ∧ e.happened check_f5708e579131_28.action = .yes) :=
  ⟨exception_iff check_f5708e579131_28 e, main_iff check_f5708e579131_28 e⟩
example : tests check_f5708e579131_28 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《内蒙古自治区大青山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8c4c7c82207
原文节选
第二十六条（节选）　涉及修筑设施的，还应当经国务院林业草原行政主管部门或者自治区人民政府林业草原行政主管部门同意，但原有居民必要的生产生活活动、原有线性基础设施的运行维护活动以及保护区管理机构依据保护区规划修筑管护巡护、科研观测、科普宣传、防灾减灾等设施的除外。
义务事项明示除外核对
-/
def check_f312c8f03281_26 : Rule :=
  ⟨"涉及修筑设施的，还", .duty, "经国务院林业草原行政主管部门或者自治区人民政府林业草原行政主管部门同意", "原有居民必要的生产生活活动、原有线性基础设施的运行维护活动以及保护区管理机构依据保护区规划修筑管护巡护、科研观测、科普宣传、防灾减灾等设施的"⟩
theorem rule_f312c8f03281_26 (e : Evidence) :
    (review check_f312c8f03281_26 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_f312c8f03281_26.exception = .yes) ∧
    (review check_f312c8f03281_26 e = ordinary check_f312c8f03281_26.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_f312c8f03281_26.exception = .no ∧ e.happened check_f312c8f03281_26.action = .yes) :=
  ⟨exception_iff check_f312c8f03281_26 e, main_iff check_f312c8f03281_26 e⟩
example : tests check_f312c8f03281_26 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90a6017ee
原文节选
第六条（节选）　举行集会、游行、示威，必须依法向主管机关提出申请并获得许可。《集会游行示威法》第七条规定不需要申请的除外。
义务事项明示除外核对
-/
def check_c1c170cfee18_6 : Rule :=
  ⟨"举行集会、游行、示威，", .duty, "依法向主管机关提出申请并获得许可", "《集会游行示威法》第七条规定不需要申请的"⟩
theorem rule_c1c170cfee18_6 (e : Evidence) :
    (review check_c1c170cfee18_6 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_c1c170cfee18_6.exception = .yes) ∧
    (review check_c1c170cfee18_6 e = ordinary check_c1c170cfee18_6.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_c1c170cfee18_6.exception = .no ∧ e.happened check_c1c170cfee18_6.action = .yes) :=
  ⟨exception_iff check_c1c170cfee18_6 e, main_iff check_c1c170cfee18_6 e⟩
example : tests check_c1c170cfee18_6 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《内蒙古自治区煤炭管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4b380f0c71
原文节选
第十条（节选）　除国家规定的协议出让情形外，煤炭矿业权应当通过招标、拍卖、挂牌等竞争性方式出让。
义务事项明示除外核对
-/
def check_907ec407a9dd_10 : Rule :=
  ⟨"煤炭矿业权", .duty, "通过招标、拍卖、挂牌等竞争性方式出让", "国家规定的协议出让情形"⟩
theorem rule_907ec407a9dd_10 (e : Evidence) :
    (review check_907ec407a9dd_10 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_907ec407a9dd_10.exception = .yes) ∧
    (review check_907ec407a9dd_10 e = ordinary check_907ec407a9dd_10.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_907ec407a9dd_10.exception = .no ∧ e.happened check_907ec407a9dd_10.action = .yes) :=
  ⟨exception_iff check_907ec407a9dd_10 e, main_iff check_907ec407a9dd_10 e⟩
example : tests check_907ec407a9dd_10 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《内蒙古自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019135ff4e892da4
原文节选
第三十二条（节选）　除法律、法规和国家另有规定外，不得对相关信用主体采取超出清单所列减损权益或者增加义务的失信惩戒措施；
禁止事项明示除外核对
-/
def check_e5e4a3629762_32 : Rule :=
  ⟨"", .ban, "对相关信用主体采取超出清单所列减损权益或者增加义务的失信惩戒措施", "法律、法规和国家另有规定"⟩
theorem rule_e5e4a3629762_32 (e : Evidence) :
    (review check_e5e4a3629762_32 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_e5e4a3629762_32.exception = .yes) ∧
    (review check_e5e4a3629762_32 e = ordinary check_e5e4a3629762_32.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_e5e4a3629762_32.exception = .no ∧ e.happened check_e5e4a3629762_32.action = .yes) :=
  ⟨exception_iff check_e5e4a3629762_32 e, main_iff check_e5e4a3629762_32 e⟩
example : tests check_e5e4a3629762_32 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
