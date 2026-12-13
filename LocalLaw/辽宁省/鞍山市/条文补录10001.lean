import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《鞍山市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbf4b83ce8
原文节选
第十一条（节选）　劳动争议调解组织的调解员应当由公道正派、热心劳动争议调解工作，并具有一定法律知识、政策水平和文化水平的成年公民担任。
义务限定核对·实施方
-/
def check_64ea01b7d744_11 : Rule :=
  ⟨"劳动争议调解组织的调解员应当", .executor, "由公道正派、热心劳动争议调解工作，并具有一定法律知识、政策水平和文化水平的成年公民担任"⟩
theorem rule_64ea01b7d744_11 (e : Evidence) :
    (review check_64ea01b7d744_11 e = .matched ↔
      e.scope check_64ea01b7d744_11.context = .yes ∧ e.linked = .yes ∧
      e.action check_64ea01b7d744_11.conduct = .yes ∧ e.qualification check_64ea01b7d744_11.aspect check_64ea01b7d744_11.conduct = .yes) ∧
    (review check_64ea01b7d744_11 e = .wrongQualification ↔
      e.scope check_64ea01b7d744_11.context = .yes ∧ e.linked = .yes ∧
      e.action check_64ea01b7d744_11.conduct = .yes ∧ e.qualification check_64ea01b7d744_11.aspect check_64ea01b7d744_11.conduct = .no) :=
  outcomes check_64ea01b7d744_11 e
example : tests check_64ea01b7d744_11 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

/- 《鞍山市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168833c2caf18c9
原文节选
第十九条（节选）　工程建设单位和参与建设的项目负责人应当在工程设计使用年限内对工程质量承担相应责任。
义务限定核对·时间地点或场合
-/
def check_b6151985deb4_19 : Rule :=
  ⟨"工程建设单位和参与建设的项目负责人应当", .occasion, "在工程设计使用年限内对工程质量承担相应责任"⟩
theorem rule_b6151985deb4_19 (e : Evidence) :
    (review check_b6151985deb4_19 e = .matched ↔
      e.scope check_b6151985deb4_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_b6151985deb4_19.conduct = .yes ∧ e.qualification check_b6151985deb4_19.aspect check_b6151985deb4_19.conduct = .yes) ∧
    (review check_b6151985deb4_19 e = .wrongQualification ↔
      e.scope check_b6151985deb4_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_b6151985deb4_19.conduct = .yes ∧ e.qualification check_b6151985deb4_19.aspect check_b6151985deb4_19.conduct = .no) :=
  outcomes check_b6151985deb4_19 e
example : tests check_b6151985deb4_19 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《鞍山市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8c9e79a22de
原文节选
第十三条（节选）　生产者和进口商应当对列入国家能源效率标识管理产品目录的用能产品标注能源效率标识，在产品包装物上或者说明书中予以说明。
义务限定核对·所涉对象
-/
def check_8849bf7d82dd_13 : Rule :=
  ⟨"生产者和进口商应当", .target, "对列入国家能源效率标识管理产品目录的用能产品标注能源效率标识，在产品包装物上或者说明书中予以说明"⟩
theorem rule_8849bf7d82dd_13 (e : Evidence) :
    (review check_8849bf7d82dd_13 e = .matched ↔
      e.scope check_8849bf7d82dd_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_8849bf7d82dd_13.conduct = .yes ∧ e.qualification check_8849bf7d82dd_13.aspect check_8849bf7d82dd_13.conduct = .yes) ∧
    (review check_8849bf7d82dd_13 e = .wrongQualification ↔
      e.scope check_8849bf7d82dd_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_8849bf7d82dd_13.conduct = .yes ∧ e.qualification check_8849bf7d82dd_13.aspect check_8849bf7d82dd_13.conduct = .no) :=
  outcomes check_8849bf7d82dd_13 e
example : tests check_8849bf7d82dd_13 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《鞍山玉佛山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6797b36d5
原文节选
第十三条（节选）　管委会应当会同市相关部门对水体进行定期检测，保证水体质量。
义务限定核对·共同参与
-/
def check_f9b6e26766b2_13 : Rule :=
  ⟨"管委会应当", .joint, "会同市相关部门对水体进行定期检测，保证水体质量"⟩
theorem rule_f9b6e26766b2_13 (e : Evidence) :
    (review check_f9b6e26766b2_13 e = .matched ↔
      e.scope check_f9b6e26766b2_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_f9b6e26766b2_13.conduct = .yes ∧ e.qualification check_f9b6e26766b2_13.aspect check_f9b6e26766b2_13.conduct = .yes) ∧
    (review check_f9b6e26766b2_13 e = .wrongQualification ↔
      e.scope check_f9b6e26766b2_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_f9b6e26766b2_13.conduct = .yes ∧ e.qualification check_f9b6e26766b2_13.aspect check_f9b6e26766b2_13.conduct = .no) :=
  outcomes check_f9b6e26766b2_13 e
example : tests check_f9b6e26766b2_13 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched] := by rfl

end LocalLaw.Supplement
