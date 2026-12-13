import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《西藏自治区学习、使用和发展藏语文的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab83d005192d
原文节选
第十四条（节选）　自治区应当采取措施培养翻译人才，重视和加强藏语文和国家通用语言文字的翻译工作。
义务限定核对·行为方式
-/
def check_530fdc978db8_14 : Rule :=
  ⟨"自治区应当", .means, "采取措施培养翻译人才，重视和加强藏语文和国家通用语言文字的翻译工作"⟩
theorem rule_530fdc978db8_14 (e : Evidence) :
    (review check_530fdc978db8_14 e = .matched ↔
      e.scope check_530fdc978db8_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_530fdc978db8_14.conduct = .yes ∧ e.qualification check_530fdc978db8_14.aspect check_530fdc978db8_14.conduct = .yes) ∧
    (review check_530fdc978db8_14 e = .wrongQualification ↔
      e.scope check_530fdc978db8_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_530fdc978db8_14.conduct = .yes ∧ e.qualification check_530fdc978db8_14.aspect check_530fdc978db8_14.conduct = .no) :=
  outcomes check_530fdc978db8_14 e
example : tests check_530fdc978db8_14 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第三十六条（节选）　正式代表候选人名单应当按照姓名藏文字根的字母顺序或者国家通用文字笔画排序。
义务限定核对·依据或标准
-/
def check_758e72528b0c_36 : Rule :=
  ⟨"正式代表候选人名单应当", .basis, "按照姓名藏文字根的字母顺序或者国家通用文字笔画排序"⟩
theorem rule_758e72528b0c_36 (e : Evidence) :
    (review check_758e72528b0c_36 e = .matched ↔
      e.scope check_758e72528b0c_36.context = .yes ∧ e.linked = .yes ∧
      e.action check_758e72528b0c_36.conduct = .yes ∧ e.qualification check_758e72528b0c_36.aspect check_758e72528b0c_36.conduct = .yes) ∧
    (review check_758e72528b0c_36 e = .wrongQualification ↔
      e.scope check_758e72528b0c_36.context = .yes ∧ e.linked = .yes ∧
      e.action check_758e72528b0c_36.conduct = .yes ∧ e.qualification check_758e72528b0c_36.aspect check_758e72528b0c_36.conduct = .no) :=
  outcomes check_758e72528b0c_36 e
example : tests check_758e72528b0c_36 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第四十五条（节选）　选举大会上，主持人应当向选民报告本选区选民登记情况，宣布正式代表候选人名单和投票注意事项，组织选民有序地进行投票。
义务限定核对·接收方
-/
def check_758e72528b0c_45 : Rule :=
  ⟨"选举大会上，主持人应当", .recipient, "向选民报告本选区选民登记情况，宣布正式代表候选人名单和投票注意事项，组织选民有序地进行投票"⟩
theorem rule_758e72528b0c_45 (e : Evidence) :
    (review check_758e72528b0c_45 e = .matched ↔
      e.scope check_758e72528b0c_45.context = .yes ∧ e.linked = .yes ∧
      e.action check_758e72528b0c_45.conduct = .yes ∧ e.qualification check_758e72528b0c_45.aspect check_758e72528b0c_45.conduct = .yes) ∧
    (review check_758e72528b0c_45 e = .wrongQualification ↔
      e.scope check_758e72528b0c_45.context = .yes ∧ e.linked = .yes ∧
      e.action check_758e72528b0c_45.conduct = .yes ∧ e.qualification check_758e72528b0c_45.aspect check_758e72528b0c_45.conduct = .no) :=
  outcomes check_758e72528b0c_45 e
example : tests check_758e72528b0c_45 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文节选
第三十九条（节选）　文身服务提供者应当在显著位置标明不向未成年人提供文身服务。
义务限定核对·时间地点或场合
-/
def check_4bf38e4a815f_39 : Rule :=
  ⟨"文身服务提供者应当", .occasion, "在显著位置标明不向未成年人提供文身服务"⟩
theorem rule_4bf38e4a815f_39 (e : Evidence) :
    (review check_4bf38e4a815f_39 e = .matched ↔
      e.scope check_4bf38e4a815f_39.context = .yes ∧ e.linked = .yes ∧
      e.action check_4bf38e4a815f_39.conduct = .yes ∧ e.qualification check_4bf38e4a815f_39.aspect check_4bf38e4a815f_39.conduct = .yes) ∧
    (review check_4bf38e4a815f_39 e = .wrongQualification ↔
      e.scope check_4bf38e4a815f_39.context = .yes ∧ e.linked = .yes ∧
      e.action check_4bf38e4a815f_39.conduct = .yes ∧ e.qualification check_4bf38e4a815f_39.aspect check_4bf38e4a815f_39.conduct = .no) :=
  outcomes check_4bf38e4a815f_39 e
example : tests check_4bf38e4a815f_39 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f56fa535a3
原文节选
第三十二条（节选）　县级以上综合档案馆应当将本办法第二十四条、第二十五条、第二十六条、第二十七条、第二十八条、第二十九条所归档的档案，按照本馆收集范围接收进馆。
义务限定核对·处置对象
-/
def check_2baa97a9bbce_32 : Rule :=
  ⟨"县级以上综合档案馆应当", .subjectMatter, "将本办法第二十四条、第二十五条、第二十六条、第二十七条、第二十八条、第二十九条所归档的档案，按照本馆收集范围接收进馆"⟩
theorem rule_2baa97a9bbce_32 (e : Evidence) :
    (review check_2baa97a9bbce_32 e = .matched ↔
      e.scope check_2baa97a9bbce_32.context = .yes ∧ e.linked = .yes ∧
      e.action check_2baa97a9bbce_32.conduct = .yes ∧ e.qualification check_2baa97a9bbce_32.aspect check_2baa97a9bbce_32.conduct = .yes) ∧
    (review check_2baa97a9bbce_32 e = .wrongQualification ↔
      e.scope check_2baa97a9bbce_32.context = .yes ∧ e.linked = .yes ∧
      e.action check_2baa97a9bbce_32.conduct = .yes ∧ e.qualification check_2baa97a9bbce_32.aspect check_2baa97a9bbce_32.conduct = .no) :=
  outcomes check_2baa97a9bbce_32 e
example : tests check_2baa97a9bbce_32 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8af45d3f0820
原文节选
第十五条（节选）　国家确定的主要农作物、主要林木和草品种在推广前应当依法通过国家级或者自治区级审定。
义务限定核对·依据或标准
-/
def check_ff32757226c4_15 : Rule :=
  ⟨"国家确定的主要农作物、主要林木和草品种在推广前应当", .basis, "依法通过国家级或者自治区级审定"⟩
theorem rule_ff32757226c4_15 (e : Evidence) :
    (review check_ff32757226c4_15 e = .matched ↔
      e.scope check_ff32757226c4_15.context = .yes ∧ e.linked = .yes ∧
      e.action check_ff32757226c4_15.conduct = .yes ∧ e.qualification check_ff32757226c4_15.aspect check_ff32757226c4_15.conduct = .yes) ∧
    (review check_ff32757226c4_15 e = .wrongQualification ↔
      e.scope check_ff32757226c4_15.context = .yes ∧ e.linked = .yes ∧
      e.action check_ff32757226c4_15.conduct = .yes ∧ e.qualification check_ff32757226c4_15.aspect check_ff32757226c4_15.conduct = .no) :=
  outcomes check_ff32757226c4_15 e
example : tests check_ff32757226c4_15 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca348ad506fa3
原文节选
第三条（节选）　科学技术事业应当坚持中国共产党的全面领导，坚持以习近平新时代中国特色社会主义思想为指导，以铸牢中华民族共同体意识、推进中华民族共同体建设为主线，坚持面向世界科技前沿、面向经济主战场、面向国家重大需求、面向人民生命健康。
义务限定核对·原则要求
-/
def check_54079843570b_3 : Rule :=
  ⟨"科学技术事业应当", .principle, "坚持中国共产党的全面领导，坚持以习近平新时代中国特色社会主义思想为指导，以铸牢中华民族共同体意识、推进中华民族共同体建设为主线，坚持面向世界科技前沿、面向经济主战场、面向国家重大需求、面向人民生命健康"⟩
theorem rule_54079843570b_3 (e : Evidence) :
    (review check_54079843570b_3 e = .matched ↔
      e.scope check_54079843570b_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_54079843570b_3.conduct = .yes ∧ e.qualification check_54079843570b_3.aspect check_54079843570b_3.conduct = .yes) ∧
    (review check_54079843570b_3 e = .wrongQualification ↔
      e.scope check_54079843570b_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_54079843570b_3.conduct = .yes ∧ e.qualification check_54079843570b_3.aspect check_54079843570b_3.conduct = .no) :=
  outcomes check_54079843570b_3 e
example : tests check_54079843570b_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文节选
第三条（节选）　自治区发展旅游业应当坚持政府主导，市场运作原则。
义务限定核对·原则要求
-/
def check_88912db05c36_3 : Rule :=
  ⟨"自治区发展旅游业应当", .principle, "坚持政府主导，市场运作原则"⟩
theorem rule_88912db05c36_3 (e : Evidence) :
    (review check_88912db05c36_3 e = .matched ↔
      e.scope check_88912db05c36_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_88912db05c36_3.conduct = .yes ∧ e.qualification check_88912db05c36_3.aspect check_88912db05c36_3.conduct = .yes) ∧
    (review check_88912db05c36_3 e = .wrongQualification ↔
      e.scope check_88912db05c36_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_88912db05c36_3.conduct = .yes ∧ e.qualification check_88912db05c36_3.aspect check_88912db05c36_3.conduct = .no) :=
  outcomes check_88912db05c36_3 e
example : tests check_88912db05c36_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区登山条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a0d5e93c123ea
原文节选
第十九条（节选）　登山活动发生人员遇难的，除遗体无法找到或者现有人力技术无法做到的情形外，登山活动发起单位应当在当年或者次年将遇难者遗体搬运下山并妥善处理。
义务限定核对·时间地点或场合
-/
def check_f134837770a5_19 : Rule :=
  ⟨"登山活动发生人员遇难的，除遗体无法找到或者现有人力技术无法做到的情形外，登山活动发起单位应当", .occasion, "在当年或者次年将遇难者遗体搬运下山并妥善处理"⟩
theorem rule_f134837770a5_19 (e : Evidence) :
    (review check_f134837770a5_19 e = .matched ↔
      e.scope check_f134837770a5_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_f134837770a5_19.conduct = .yes ∧ e.qualification check_f134837770a5_19.aspect check_f134837770a5_19.conduct = .yes) ∧
    (review check_f134837770a5_19 e = .wrongQualification ↔
      e.scope check_f134837770a5_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_f134837770a5_19.conduct = .yes ∧ e.qualification check_f134837770a5_19.aspect check_f134837770a5_19.conduct = .no) :=
  outcomes check_f134837770a5_19 e
example : tests check_f134837770a5_19 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca33c33fa6dac
原文节选
第三十条（节选）　通信设施终止使用、不需要继续保留的，通信设施产权人应当及时拆除，并做好清理工作。
义务限定核对·时机与频次
-/
def check_6c815ebee569_30 : Rule :=
  ⟨"通信设施终止使用、不需要继续保留的，通信设施产权人应当", .timing, "及时拆除，并做好清理工作"⟩
theorem rule_6c815ebee569_30 (e : Evidence) :
    (review check_6c815ebee569_30 e = .matched ↔
      e.scope check_6c815ebee569_30.context = .yes ∧ e.linked = .yes ∧
      e.action check_6c815ebee569_30.conduct = .yes ∧ e.qualification check_6c815ebee569_30.aspect check_6c815ebee569_30.conduct = .yes) ∧
    (review check_6c815ebee569_30 e = .wrongQualification ↔
      e.scope check_6c815ebee569_30.context = .yes ∧ e.linked = .yes ∧
      e.action check_6c815ebee569_30.conduct = .yes ∧ e.qualification check_6c815ebee569_30.aspect check_6c815ebee569_30.conduct = .no) :=
  outcomes check_6c815ebee569_30 e
example : tests check_6c815ebee569_30 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending] := by rfl

end LocalLaw.Supplement
