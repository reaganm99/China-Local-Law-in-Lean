import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《吉林市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a04603d7b5bd9
原文节选
第六条（节选）　物业服务用房的位置和建筑面积应当在建设工程规划许可证及其附件或者规划图中载明。
义务限定核对·时间地点或场合
-/
def check_8b1d0031dabf_6 : Rule :=
  ⟨"物业服务用房的位置和建筑面积应当", .occasion, "在建设工程规划许可证及其附件或者规划图中载明"⟩
theorem rule_8b1d0031dabf_6 (e : Evidence) :
    (review check_8b1d0031dabf_6 e = .matched ↔
      e.scope check_8b1d0031dabf_6.context = .yes ∧ e.linked = .yes ∧
      e.action check_8b1d0031dabf_6.conduct = .yes ∧ e.qualification check_8b1d0031dabf_6.aspect check_8b1d0031dabf_6.conduct = .yes) ∧
    (review check_8b1d0031dabf_6 e = .wrongQualification ↔
      e.scope check_8b1d0031dabf_6.context = .yes ∧ e.linked = .yes ∧
      e.action check_8b1d0031dabf_6.conduct = .yes ∧ e.qualification check_8b1d0031dabf_6.aspect check_8b1d0031dabf_6.conduct = .no) :=
  outcomes check_8b1d0031dabf_6 e
example : tests check_8b1d0031dabf_6 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447
原文节选
第三十六条（节选）　因城市建设需要拆迁的房屋，拆迁人应当在拆迁补偿安置协议书签订后、拆除实施前持房屋权属证书、拆迁许可证、建设位置规划红线图等文件，申请房屋权属转移以及注销登记。
义务限定核对·时间地点或场合
-/
def check_eb81c31c59b4_36 : Rule :=
  ⟨"因城市建设需要拆迁的房屋，拆迁人应当", .occasion, "在拆迁补偿安置协议书签订后、拆除实施前持房屋权属证书、拆迁许可证、建设位置规划红线图等文件，申请房屋权属转移以及注销登记"⟩
theorem rule_eb81c31c59b4_36 (e : Evidence) :
    (review check_eb81c31c59b4_36 e = .matched ↔
      e.scope check_eb81c31c59b4_36.context = .yes ∧ e.linked = .yes ∧
      e.action check_eb81c31c59b4_36.conduct = .yes ∧ e.qualification check_eb81c31c59b4_36.aspect check_eb81c31c59b4_36.conduct = .yes) ∧
    (review check_eb81c31c59b4_36 e = .wrongQualification ↔
      e.scope check_eb81c31c59b4_36.context = .yes ∧ e.linked = .yes ∧
      e.action check_eb81c31c59b4_36.conduct = .yes ∧ e.qualification check_eb81c31c59b4_36.aspect check_eb81c31c59b4_36.conduct = .no) :=
  outcomes check_eb81c31c59b4_36 e
example : tests check_eb81c31c59b4_36 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2a7aa0205
原文节选
第三十条（节选）　拣集烧柴必须在林业主管部门指定区域内进行。
义务限定核对·时间地点或场合
-/
def check_ccb04b3dc651_30 : Rule :=
  ⟨"拣集烧柴必须", .occasion, "在林业主管部门指定区域内进行"⟩
theorem rule_ccb04b3dc651_30 (e : Evidence) :
    (review check_ccb04b3dc651_30 e = .matched ↔
      e.scope check_ccb04b3dc651_30.context = .yes ∧ e.linked = .yes ∧
      e.action check_ccb04b3dc651_30.conduct = .yes ∧ e.qualification check_ccb04b3dc651_30.aspect check_ccb04b3dc651_30.conduct = .yes) ∧
    (review check_ccb04b3dc651_30 e = .wrongQualification ↔
      e.scope check_ccb04b3dc651_30.context = .yes ∧ e.linked = .yes ∧
      e.action check_ccb04b3dc651_30.conduct = .yes ∧ e.qualification check_ccb04b3dc651_30.aspect check_ccb04b3dc651_30.conduct = .no) :=
  outcomes check_ccb04b3dc651_30 e
example : tests check_ccb04b3dc651_30 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e199144f2b
原文节选
第十六条（节选）　城市的公共绿地、居住区绿地、风景林地和干道绿化带等绿化工程的设计方案，必须按照批准的设计方案进行施工。
义务限定核对·依据或标准
-/
def check_97a3e3e7b107_16 : Rule :=
  ⟨"城市的公共绿地、居住区绿地、风景林地和干道绿化带等绿化工程的设计方案，必须", .basis, "按照批准的设计方案进行施工"⟩
theorem rule_97a3e3e7b107_16 (e : Evidence) :
    (review check_97a3e3e7b107_16 e = .matched ↔
      e.scope check_97a3e3e7b107_16.context = .yes ∧ e.linked = .yes ∧
      e.action check_97a3e3e7b107_16.conduct = .yes ∧ e.qualification check_97a3e3e7b107_16.aspect check_97a3e3e7b107_16.conduct = .yes) ∧
    (review check_97a3e3e7b107_16 e = .wrongQualification ↔
      e.scope check_97a3e3e7b107_16.context = .yes ∧ e.linked = .yes ∧
      e.action check_97a3e3e7b107_16.conduct = .yes ∧ e.qualification check_97a3e3e7b107_16.aspect check_97a3e3e7b107_16.conduct = .no) :=
  outcomes check_97a3e3e7b107_16 e
example : tests check_97a3e3e7b107_16 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
