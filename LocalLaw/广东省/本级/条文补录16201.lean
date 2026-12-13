import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《广东省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b771d4e7926d5
原文节选
第七条（节选）　县级以上人民政府及有关部门按照国家和省的有关规定，对在中医药事业中做出突出贡献的组织和个人给予表彰、奖励。
分句明示机构与承办事项
-/
def check_a5727a6fbf98_7 : Rule :=
  ⟨"县级以上人民政府及有关部门", "按照国家和省的有关规定，对在中医药事业中做出突出贡献的组织和个人给予表彰、奖励", .responsible⟩
theorem rule_a5727a6fbf98_7 (e : Evidence) :
    review check_a5727a6fbf98_7 e = finding check_a5727a6fbf98_7.role true ↔ e.sameCase = true ∧
    e.identity check_a5727a6fbf98_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a5727a6fbf98_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a5727a6fbf98_7.office check_a5727a6fbf98_7.remit = .yes :=
  seen_iff check_a5727a6fbf98_7 e
example : tests check_a5727a6fbf98_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837cf697754
原文节选
第七条（节选）　企业联合会、工商业联合会、协会、商会等企业方面代表组织协助企业建立健全集体协商和集体合同制度。
分句明示机构与承办事项
-/
def check_bc12a371715c_7 : Rule :=
  ⟨"企业联合会、工商业联合会、协会、商会等企业方面代表组织", "协助企业建立健全集体协商和集体合同制度", .responsible⟩
theorem rule_bc12a371715c_7 (e : Evidence) :
    review check_bc12a371715c_7 e = finding check_bc12a371715c_7.role true ↔ e.sameCase = true ∧
    e.identity check_bc12a371715c_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bc12a371715c_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bc12a371715c_7.office check_bc12a371715c_7.remit = .yes :=
  seen_iff check_bc12a371715c_7 e
example : tests check_bc12a371715c_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省促进粤港澳大湾区海上搜寻救助合作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed3684356205a
原文节选
第六条（节选）　公安、应急管理、民政、交通运输、卫生健康、财政、生态环境、自然资源、海洋综合执法、海事、海警、海关、边检、民航、救助、打捞、气象、通信、港澳事务、外事等有关单位在各自职责范围内做好粤港澳大湾区海上搜救合作的相关工作。
分句明示机构与承办事项
-/
def check_336f6937fc80_6 : Rule :=
  ⟨"公安、应急管理、民政、交通运输、卫生健康、财政、生态环境、自然资源、海洋综合执法、海事、海警、海关、边检、民航、救助、打捞、气象、通信、港澳事务、外事等有关单位", "在各自职责范围内做好粤港澳大湾区海上搜救合作的相关工作", .responsible⟩
theorem rule_336f6937fc80_6 (e : Evidence) :
    review check_336f6937fc80_6 e = finding check_336f6937fc80_6.role true ↔ e.sameCase = true ∧
    e.identity check_336f6937fc80_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_336f6937fc80_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_336f6937fc80_6.office check_336f6937fc80_6.remit = .yes :=
  seen_iff check_336f6937fc80_6 e
example : tests check_336f6937fc80_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f90762126a4a
原文节选
第七十条（节选）　县级以上人民政府市场监督管理部门依法对养老服务广告、产品用品、食品药品、价格等实施监督管理。
分句明示机构与承办事项
-/
def check_5097f06455cc_70 : Rule :=
  ⟨"县级以上人民政府市场监督管理部门", "依法对养老服务广告、产品用品、食品药品、价格等实施监督管理", .responsible⟩
theorem rule_5097f06455cc_70 (e : Evidence) :
    review check_5097f06455cc_70 e = finding check_5097f06455cc_70.role true ↔ e.sameCase = true ∧
    e.identity check_5097f06455cc_70.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5097f06455cc_70.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5097f06455cc_70.office check_5097f06455cc_70.remit = .yes :=
  seen_iff check_5097f06455cc_70 e
example : tests check_5097f06455cc_70 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第五条（节选）　村民委员会、居民委员会协助乡镇人民政府、街道办事处做好学校安全工作。
分句明示机构与承办事项
-/
def check_1f6be3fb7d81_5 : Rule :=
  ⟨"村民委员会、居民委员会", "协助乡镇人民政府、街道办事处做好学校安全工作", .responsible⟩
theorem rule_1f6be3fb7d81_5 (e : Evidence) :
    review check_1f6be3fb7d81_5 e = finding check_1f6be3fb7d81_5.role true ↔ e.sameCase = true ∧
    e.identity check_1f6be3fb7d81_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1f6be3fb7d81_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1f6be3fb7d81_5.office check_1f6be3fb7d81_5.remit = .yes :=
  seen_iff check_1f6be3fb7d81_5 e
example : tests check_1f6be3fb7d81_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e754b42680
原文节选
第二十七条（节选）　人民调解委员会受理调解发生在公民之间、公民与法人或者其他组织之间的民间纠纷。
分句明示机构与承办事项
-/
def check_7bba3c8420ee_27 : Rule :=
  ⟨"人民调解委员会", "受理调解发生在公民之间、公民与法人或者其他组织之间的民间纠纷", .responsible⟩
theorem rule_7bba3c8420ee_27 (e : Evidence) :
    review check_7bba3c8420ee_27 e = finding check_7bba3c8420ee_27.role true ↔ e.sameCase = true ∧
    e.identity check_7bba3c8420ee_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7bba3c8420ee_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7bba3c8420ee_27.office check_7bba3c8420ee_27.remit = .yes :=
  seen_iff check_7bba3c8420ee_27 e
example : tests check_7bba3c8420ee_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016532bababa0184
原文节选
第八条（节选）　省级残疾人联合会和卫生健康部门共同确定残疾评定医院或者专业机构。
分句明示机构与承办事项
-/
def check_effc2d126e0f_8 : Rule :=
  ⟨"省级残疾人联合会和卫生健康部门", "共同确定残疾评定医院或者专业机构", .responsible⟩
theorem rule_effc2d126e0f_8 (e : Evidence) :
    review check_effc2d126e0f_8 e = finding check_effc2d126e0f_8.role true ↔ e.sameCase = true ∧
    e.identity check_effc2d126e0f_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_effc2d126e0f_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_effc2d126e0f_8.office check_effc2d126e0f_8.remit = .yes :=
  seen_iff check_effc2d126e0f_8 e
example : tests check_effc2d126e0f_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915518dbd50834
原文节选
第三条（节选）　各级人民政府负责本办法的组织实施，协调、督促有关行政部门做好保护消费者合法权益的工作。
分句明示机构与承办事项
-/
def check_4b7ae1f89117_3 : Rule :=
  ⟨"各级人民政府", "负责本办法的组织实施，协调、督促有关行政部门做好保护消费者合法权益的工作", .responsible⟩
theorem rule_4b7ae1f89117_3 (e : Evidence) :
    review check_4b7ae1f89117_3 e = finding check_4b7ae1f89117_3.role true ↔ e.sameCase = true ∧
    e.identity check_4b7ae1f89117_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4b7ae1f89117_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4b7ae1f89117_3.office check_4b7ae1f89117_3.remit = .yes :=
  seen_iff check_4b7ae1f89117_3 e
example : tests check_4b7ae1f89117_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省岭南中药材保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194831aca724fcd
原文节选
第五条（节选）　县级以上人民政府根据需要建立岭南中药材保护联席会议制度，统筹协调保护工作。
分句明示机构与承办事项
-/
def check_9a527fc6e3f4_5 : Rule :=
  ⟨"县级以上人民政府", "根据需要建立岭南中药材保护联席会议制度，统筹协调保护工作", .responsible⟩
theorem rule_9a527fc6e3f4_5 (e : Evidence) :
    review check_9a527fc6e3f4_5 e = finding check_9a527fc6e3f4_5.role true ↔ e.sameCase = true ∧
    e.identity check_9a527fc6e3f4_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9a527fc6e3f4_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9a527fc6e3f4_5.office check_9a527fc6e3f4_5.remit = .yes :=
  seen_iff check_9a527fc6e3f4_5 e
example : tests check_9a527fc6e3f4_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文节选
第四十九条（节选）　工会组织依法维护工伤职工的合法权益，对用人单位的工伤保险工作实行监督。
分句明示机构与承办事项
-/
def check_bc79c915c2e6_49 : Rule :=
  ⟨"工会组织", "依法维护工伤职工的合法权益，对用人单位的工伤保险工作实行监督", .responsible⟩
theorem rule_bc79c915c2e6_49 (e : Evidence) :
    review check_bc79c915c2e6_49 e = finding check_bc79c915c2e6_49.role true ↔ e.sameCase = true ∧
    e.identity check_bc79c915c2e6_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bc79c915c2e6_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bc79c915c2e6_49.office check_bc79c915c2e6_49.remit = .yes :=
  seen_iff check_bc79c915c2e6_49 e
example : tests check_bc79c915c2e6_49 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文节选
第五条（节选）　工程质量监督机构根据住房城乡建设主管部门或者交通运输、水行政等主管部门的委托，依据法律、法规和工程建设强制性标准实施建设工程质量监督管理。
分句明示机构与承办事项
-/
def check_fd2496bc8ea2_5 : Rule :=
  ⟨"工程质量监督机构", "根据住房城乡建设主管部门或者交通运输、水行政等主管部门的委托，依据法律、法规和工程建设强制性标准实施建设工程质量监督管理", .responsible⟩
theorem rule_fd2496bc8ea2_5 (e : Evidence) :
    review check_fd2496bc8ea2_5 e = finding check_fd2496bc8ea2_5.role true ↔ e.sameCase = true ∧
    e.identity check_fd2496bc8ea2_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fd2496bc8ea2_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fd2496bc8ea2_5.office check_fd2496bc8ea2_5.remit = .yes :=
  seen_iff check_fd2496bc8ea2_5 e
example : tests check_fd2496bc8ea2_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fcd760f9b
原文节选
第六条（节选）　乡、民族乡、镇人民政府负责指导村民委员会完善村务公开规章制度，督查村民委员会履行村务公开职责情况，指导村民委员会解决村务公开有关异议，对村民委员会成员、村务监督委员会成员进行村务公开业务培训，并加强对村民有关村务公开法律法规的宣传普及。
分句明示机构与承办事项
-/
def check_1cfec205f617_6 : Rule :=
  ⟨"乡、民族乡、镇人民政府", "负责指导村民委员会完善村务公开规章制度，督查村民委员会履行村务公开职责情况，指导村民委员会解决村务公开有关异议，对村民委员会成员、村务监督委员会成员进行村务公开业务培训，并加强对村民有关村务公开法律法规的宣传普及", .responsible⟩
theorem rule_1cfec205f617_6 (e : Evidence) :
    review check_1cfec205f617_6 e = finding check_1cfec205f617_6.role true ↔ e.sameCase = true ∧
    e.identity check_1cfec205f617_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1cfec205f617_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1cfec205f617_6.office check_1cfec205f617_6.remit = .yes :=
  seen_iff check_1cfec205f617_6 e
example : tests check_1cfec205f617_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文节选
第二十四条（节选）　县级以上人民政府依法受理和调处本行政区域内的林权争议。
分句明示机构与承办事项
-/
def check_49b213a3db02_24 : Rule :=
  ⟨"县级以上人民政府", "依法受理和调处本行政区域内的林权争议", .responsible⟩
theorem rule_49b213a3db02_24 (e : Evidence) :
    review check_49b213a3db02_24 e = finding check_49b213a3db02_24.role true ↔ e.sameCase = true ∧
    e.identity check_49b213a3db02_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_49b213a3db02_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_49b213a3db02_24.office check_49b213a3db02_24.remit = .yes :=
  seen_iff check_49b213a3db02_24 e
example : tests check_49b213a3db02_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文节选
第四条（节选）　乡镇人民政府、街道办事处协助做好特种设备安全监督管理工作。
分句明示机构与承办事项
-/
def check_ecbb29321be5_4 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "协助做好特种设备安全监督管理工作", .responsible⟩
theorem rule_ecbb29321be5_4 (e : Evidence) :
    review check_ecbb29321be5_4 e = finding check_ecbb29321be5_4.role true ↔ e.sameCase = true ∧
    e.identity check_ecbb29321be5_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ecbb29321be5_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ecbb29321be5_4.office check_ecbb29321be5_4.remit = .yes :=
  seen_iff check_ecbb29321be5_4 e
example : tests check_ecbb29321be5_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文节选
第四十条（节选）　特种设备安全监督管理部门依法对从事特种设备活动的单位和个人实施安全监察，对在用特种设备涉及安全的部分项目组织实施监督抽查检验，对移动式压力容器和气瓶充装单位的气体质量实施监督抽查。
分句明示机构与承办事项
-/
def check_ecbb29321be5_40 : Rule :=
  ⟨"特种设备安全监督管理部门", "依法对从事特种设备活动的单位和个人实施安全监察，对在用特种设备涉及安全的部分项目组织实施监督抽查检验，对移动式压力容器和气瓶充装单位的气体质量实施监督抽查", .responsible⟩
theorem rule_ecbb29321be5_40 (e : Evidence) :
    review check_ecbb29321be5_40 e = finding check_ecbb29321be5_40.role true ↔ e.sameCase = true ∧
    e.identity check_ecbb29321be5_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ecbb29321be5_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ecbb29321be5_40.office check_ecbb29321be5_40.remit = .yes :=
  seen_iff check_ecbb29321be5_40 e
example : tests check_ecbb29321be5_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3ad3a22b9
原文节选
第四条（节选）　乡镇人民政府、街道办事处协助做好电梯使用安全监督管理工作。
分句明示机构与承办事项
-/
def check_14da31b3fd67_4 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "协助做好电梯使用安全监督管理工作", .responsible⟩
theorem rule_14da31b3fd67_4 (e : Evidence) :
    review check_14da31b3fd67_4 e = finding check_14da31b3fd67_4.role true ↔ e.sameCase = true ∧
    e.identity check_14da31b3fd67_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_14da31b3fd67_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_14da31b3fd67_4.office check_14da31b3fd67_4.remit = .yes :=
  seen_iff check_14da31b3fd67_4 e
example : tests check_14da31b3fd67_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c46b30b12
原文节选
第二十二条（节选）　县级以上各级人民代表大会审查本级社会保险基金总预算草案及本级社会保险基金总预算执行情况；
分句明示机构与承办事项
-/
def check_1f31acfacfe0_22 : Rule :=
  ⟨"县级以上各级人民代表大会", "审查本级社会保险基金总预算草案及本级社会保险基金总预算执行情况", .responsible⟩
theorem rule_1f31acfacfe0_22 (e : Evidence) :
    review check_1f31acfacfe0_22 e = finding check_1f31acfacfe0_22.role true ↔ e.sameCase = true ∧
    e.identity check_1f31acfacfe0_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1f31acfacfe0_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1f31acfacfe0_22.office check_1f31acfacfe0_22.remit = .yes :=
  seen_iff check_1f31acfacfe0_22 e
example : tests check_1f31acfacfe0_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c46b30b12
原文节选
第二十六条（节选）　县级以上各级人民代表大会常务委员会依法对社会保险相关规范性文件进行备案审查。
分句明示机构与承办事项
-/
def check_1f31acfacfe0_26 : Rule :=
  ⟨"县级以上各级人民代表大会常务委员会", "依法对社会保险相关规范性文件进行备案审查", .responsible⟩
theorem rule_1f31acfacfe0_26 (e : Evidence) :
    review check_1f31acfacfe0_26 e = finding check_1f31acfacfe0_26.role true ↔ e.sameCase = true ∧
    e.identity check_1f31acfacfe0_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1f31acfacfe0_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1f31acfacfe0_26.office check_1f31acfacfe0_26.remit = .yes :=
  seen_iff check_1f31acfacfe0_26 e
example : tests check_1f31acfacfe0_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省租赁房屋治安管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e080a071ec
原文节选
第三条（节选）　各级人民政府领导和协调本行政区域内租赁房屋的治安管理工作，保障工作人员和经费。
分句明示机构与承办事项
-/
def check_d6857baa7519_3 : Rule :=
  ⟨"各级人民政府", "领导和协调本行政区域内租赁房屋的治安管理工作，保障工作人员和经费", .responsible⟩
theorem rule_d6857baa7519_3 (e : Evidence) :
    review check_d6857baa7519_3 e = finding check_d6857baa7519_3.role true ↔ e.sameCase = true ∧
    e.identity check_d6857baa7519_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d6857baa7519_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d6857baa7519_3.office check_d6857baa7519_3.remit = .yes :=
  seen_iff check_d6857baa7519_3 e
example : tests check_d6857baa7519_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ee6b0e060d4
原文节选
第三十三条（节选）　县级以上人民政府有关部门在各自职责范围内负责制定促进职业教育校企合作办学的相关政策，引导行业企业开展校企合作。
分句明示机构与承办事项
-/
def check_dcad5e46f835_33 : Rule :=
  ⟨"县级以上人民政府有关部门", "在各自职责范围内负责制定促进职业教育校企合作办学的相关政策，引导行业企业开展校企合作", .responsible⟩
theorem rule_dcad5e46f835_33 (e : Evidence) :
    review check_dcad5e46f835_33 e = finding check_dcad5e46f835_33.role true ↔ e.sameCase = true ∧
    e.identity check_dcad5e46f835_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dcad5e46f835_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dcad5e46f835_33.office check_dcad5e46f835_33.remit = .yes :=
  seen_iff check_dcad5e46f835_33 e
example : tests check_dcad5e46f835_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166b04e5703089f
原文节选
第十一条（节选）　各级护路护线联防组织按照规定协调有关部门和单位做好治安整治、安全隐患排查治理等护路护线相关工作。
分句明示机构与承办事项
-/
def check_e0da50bc38ba_11 : Rule :=
  ⟨"各级护路护线联防组织", "按照规定协调有关部门和单位做好治安整治、安全隐患排查治理等护路护线相关工作", .responsible⟩
theorem rule_e0da50bc38ba_11 (e : Evidence) :
    review check_e0da50bc38ba_11 e = finding check_e0da50bc38ba_11.role true ↔ e.sameCase = true ∧
    e.identity check_e0da50bc38ba_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e0da50bc38ba_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e0da50bc38ba_11.office check_e0da50bc38ba_11.remit = .yes :=
  seen_iff check_e0da50bc38ba_11 e
example : tests check_e0da50bc38ba_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文节选
第四条（节选）　县级以上人民政府对本行政区域的食品安全监督管理工作负责，统一领导、组织、协调本行政区域的食品安全监督管理工作以及食品安全突发事件应对工作，建立健全食品安全监督管理协调机制，落实食品安全监督管理责任。
分句明示机构与承办事项
-/
def check_963e732d8d37_4 : Rule :=
  ⟨"县级以上人民政府", "对本行政区域的食品安全监督管理工作负责，统一领导、组织、协调本行政区域的食品安全监督管理工作以及食品安全突发事件应对工作，建立健全食品安全监督管理协调机制，落实食品安全监督管理责任", .responsible⟩
theorem rule_963e732d8d37_4 (e : Evidence) :
    review check_963e732d8d37_4 e = finding check_963e732d8d37_4.role true ↔ e.sameCase = true ∧
    e.identity check_963e732d8d37_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_963e732d8d37_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_963e732d8d37_4.office check_963e732d8d37_4.remit = .yes :=
  seen_iff check_963e732d8d37_4 e
example : tests check_963e732d8d37_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfaf201e8f
原文节选
第四条（节选）　县级以上人民政府统一领导、组织、协调本行政区域的食品小作坊和食品摊贩的综合治理和监督管理工作。
分句明示机构与承办事项
-/
def check_3a2b557dc59b_4 : Rule :=
  ⟨"县级以上人民政府", "统一领导、组织、协调本行政区域的食品小作坊和食品摊贩的综合治理和监督管理工作", .responsible⟩
theorem rule_3a2b557dc59b_4 (e : Evidence) :
    review check_3a2b557dc59b_4 e = finding check_3a2b557dc59b_4.role true ↔ e.sameCase = true ∧
    e.identity check_3a2b557dc59b_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3a2b557dc59b_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3a2b557dc59b_4.office check_3a2b557dc59b_4.remit = .yes :=
  seen_iff check_3a2b557dc59b_4 e
example : tests check_3a2b557dc59b_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
