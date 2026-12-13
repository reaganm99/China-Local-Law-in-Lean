import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《银川市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815eaf556b5
原文节选
第十一条（节选）　地下管线建设工程应当依据地下管线现状资料进行规划设计。
义务限定核对·依据或标准
-/
def check_42b2fb308f78_11 : Rule :=
  ⟨"地下管线建设工程应当", .basis, "依据地下管线现状资料进行规划设计"⟩
theorem rule_42b2fb308f78_11 (e : Evidence) :
    (review check_42b2fb308f78_11 e = .matched ↔
      e.scope check_42b2fb308f78_11.context = .yes ∧ e.linked = .yes ∧
      e.action check_42b2fb308f78_11.conduct = .yes ∧ e.qualification check_42b2fb308f78_11.aspect check_42b2fb308f78_11.conduct = .yes) ∧
    (review check_42b2fb308f78_11 e = .wrongQualification ↔
      e.scope check_42b2fb308f78_11.context = .yes ∧ e.linked = .yes ∧
      e.action check_42b2fb308f78_11.conduct = .yes ∧ e.qualification check_42b2fb308f78_11.aspect check_42b2fb308f78_11.conduct = .no) :=
  outcomes check_42b2fb308f78_11 e
example : tests check_42b2fb308f78_11 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《银川市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6e2ef3426f2c
原文节选
第二十条（节选）　以出让方式提供国有土地使用权的建设项目，在出让前应当由自然资源主管部门依据控制性详细规划提出规划条件，作为国有土地使用权出让合同的组成部分。
义务限定核对·实施方
-/
def check_1b8f1ea5abd0_20 : Rule :=
  ⟨"以出让方式提供国有土地使用权的建设项目，在出让前应当", .executor, "由自然资源主管部门依据控制性详细规划提出规划条件，作为国有土地使用权出让合同的组成部分"⟩
theorem rule_1b8f1ea5abd0_20 (e : Evidence) :
    (review check_1b8f1ea5abd0_20 e = .matched ↔
      e.scope check_1b8f1ea5abd0_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_1b8f1ea5abd0_20.conduct = .yes ∧ e.qualification check_1b8f1ea5abd0_20.aspect check_1b8f1ea5abd0_20.conduct = .yes) ∧
    (review check_1b8f1ea5abd0_20 e = .wrongQualification ↔
      e.scope check_1b8f1ea5abd0_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_1b8f1ea5abd0_20.conduct = .yes ∧ e.qualification check_1b8f1ea5abd0_20.aspect check_1b8f1ea5abd0_20.conduct = .no) :=
  outcomes check_1b8f1ea5abd0_20 e
example : tests check_1b8f1ea5abd0_20 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

/- 《银川市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d5dc2ca4af6
原文节选
第三十一条（节选）　其他管线应当根据规划逐步迁入城市综合管廊。
义务限定核对·依据或标准
-/
def check_bf4c1a855f11_31 : Rule :=
  ⟨"其他管线应当", .basis, "根据规划逐步迁入城市综合管廊"⟩
theorem rule_bf4c1a855f11_31 (e : Evidence) :
    (review check_bf4c1a855f11_31 e = .matched ↔
      e.scope check_bf4c1a855f11_31.context = .yes ∧ e.linked = .yes ∧
      e.action check_bf4c1a855f11_31.conduct = .yes ∧ e.qualification check_bf4c1a855f11_31.aspect check_bf4c1a855f11_31.conduct = .yes) ∧
    (review check_bf4c1a855f11_31 e = .wrongQualification ↔
      e.scope check_bf4c1a855f11_31.context = .yes ∧ e.linked = .yes ∧
      e.action check_bf4c1a855f11_31.conduct = .yes ∧ e.qualification check_bf4c1a855f11_31.aspect check_bf4c1a855f11_31.conduct = .no) :=
  outcomes check_bf4c1a855f11_31 e
example : tests check_bf4c1a855f11_31 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《银川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3ed8300d084f
原文节选
第五条（节选）　国家机关工作人员、人大代表和政协委员、教育工作者、公众人物、先进模范人物等应当在文明行为促进工作中发挥表率作用。
义务限定核对·时间地点或场合
-/
def check_c8cd96b0ebe2_5 : Rule :=
  ⟨"国家机关工作人员、人大代表和政协委员、教育工作者、公众人物、先进模范人物等应当", .occasion, "在文明行为促进工作中发挥表率作用"⟩
theorem rule_c8cd96b0ebe2_5 (e : Evidence) :
    (review check_c8cd96b0ebe2_5 e = .matched ↔
      e.scope check_c8cd96b0ebe2_5.context = .yes ∧ e.linked = .yes ∧
      e.action check_c8cd96b0ebe2_5.conduct = .yes ∧ e.qualification check_c8cd96b0ebe2_5.aspect check_c8cd96b0ebe2_5.conduct = .yes) ∧
    (review check_c8cd96b0ebe2_5 e = .wrongQualification ↔
      e.scope check_c8cd96b0ebe2_5.context = .yes ∧ e.linked = .yes ∧
      e.action check_c8cd96b0ebe2_5.conduct = .yes ∧ e.qualification check_c8cd96b0ebe2_5.aspect check_c8cd96b0ebe2_5.conduct = .no) :=
  outcomes check_c8cd96b0ebe2_5 e
example : tests check_c8cd96b0ebe2_5 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《银川市牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820fa2d62a4
原文节选
第六条（节选）　单位名称牌匾标识和建筑物名称牌匾标识应当根据有关规定或者按照传统习惯，设置在建筑物的檐口下方、底层门楣上方、建筑物临街方向的墙体上。
义务限定核对·依据或标准
-/
def check_246ce45bf2fa_6 : Rule :=
  ⟨"单位名称牌匾标识和建筑物名称牌匾标识应当", .basis, "根据有关规定或者按照传统习惯，设置在建筑物的檐口下方、底层门楣上方、建筑物临街方向的墙体上"⟩
theorem rule_246ce45bf2fa_6 (e : Evidence) :
    (review check_246ce45bf2fa_6 e = .matched ↔
      e.scope check_246ce45bf2fa_6.context = .yes ∧ e.linked = .yes ∧
      e.action check_246ce45bf2fa_6.conduct = .yes ∧ e.qualification check_246ce45bf2fa_6.aspect check_246ce45bf2fa_6.conduct = .yes) ∧
    (review check_246ce45bf2fa_6 e = .wrongQualification ↔
      e.scope check_246ce45bf2fa_6.context = .yes ∧ e.linked = .yes ∧
      e.action check_246ce45bf2fa_6.conduct = .yes ∧ e.qualification check_246ce45bf2fa_6.aspect check_246ce45bf2fa_6.conduct = .no) :=
  outcomes check_246ce45bf2fa_6 e
example : tests check_246ce45bf2fa_6 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《银川经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815dfd956a9
原文节选
第五条（节选）　开发区财政应当对承担开发区社会事务管理的所在地人民政府给予补贴。
义务限定核对·所涉对象
-/
def check_d8d1d272783e_5 : Rule :=
  ⟨"开发区财政应当", .target, "对承担开发区社会事务管理的所在地人民政府给予补贴"⟩
theorem rule_d8d1d272783e_5 (e : Evidence) :
    (review check_d8d1d272783e_5 e = .matched ↔
      e.scope check_d8d1d272783e_5.context = .yes ∧ e.linked = .yes ∧
      e.action check_d8d1d272783e_5.conduct = .yes ∧ e.qualification check_d8d1d272783e_5.aspect check_d8d1d272783e_5.conduct = .yes) ∧
    (review check_d8d1d272783e_5 e = .wrongQualification ↔
      e.scope check_d8d1d272783e_5.context = .yes ∧ e.linked = .yes ∧
      e.action check_d8d1d272783e_5.conduct = .yes ∧ e.qualification check_d8d1d272783e_5.aspect check_d8d1d272783e_5.conduct = .no) :=
  outcomes check_d8d1d272783e_5 e
example : tests check_d8d1d272783e_5 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
