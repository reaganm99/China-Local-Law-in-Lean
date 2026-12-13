import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《吉林省人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a3304a0d2ec8
原文节选
第二条（节选）　省人大常委会的人事任免工作，坚持党的全面领导和党管干部原则，深入贯彻新时代党的组织路线和干部工作方针政策，坚持新时期好干部标准，坚持德才兼备、以德为先，实行民主集中制，严格依照法定程序进行。
转引依据与办理记录
-/
def check_9dd387639822_2 : Rule :=
  ⟨"省人大常委会的人事任免工作，坚持党的全面领导和党管干部原则，深入贯彻新时代党的组织路线和干部工作方针政策，坚持新时期好干部标准，坚持德才兼备、以德为先，实行民主集中制，严格", "法定程序", "进行", .direct⟩
theorem rule_9dd387639822_2 (e : Evidence) :
    documented check_9dd387639822_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_9dd387639822_2.matter = .yes ∧
      e.identified check_9dd387639822_2.basis = .yes ∧ e.fits check_9dd387639822_2.matter check_9dd387639822_2.basis = .yes ∧
      condition check_9dd387639822_2.mode e = true ∧ e.performed check_9dd387639822_2.basis check_9dd387639822_2.action = .yes :=
  documented_iff check_9dd387639822_2 e
example : tests check_9dd387639822_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《吉林省人民代表大会常务委员会批准民族自治地方自治条例和单行条例工作程序的规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975dd01e807091
原文节选
第十八条（节选）　经省人大常委会批准的自治条例和单行条例，如需修改和废止，按照本规定的程序进行。
转引依据与办理记录
-/
def check_43fe1e81f13c_18 : Rule :=
  ⟨"经省人大常委会批准的自治条例和单行条例，如需修改和废止，", "本规定的程序", "进行", .direct⟩
theorem rule_43fe1e81f13c_18 (e : Evidence) :
    documented check_43fe1e81f13c_18 e = true ↔ e.sameVersion = true ∧ e.inScope check_43fe1e81f13c_18.matter = .yes ∧
      e.identified check_43fe1e81f13c_18.basis = .yes ∧ e.fits check_43fe1e81f13c_18.matter check_43fe1e81f13c_18.basis = .yes ∧
      condition check_43fe1e81f13c_18.mode e = true ∧ e.performed check_43fe1e81f13c_18.basis check_43fe1e81f13c_18.action = .yes :=
  documented_iff check_43fe1e81f13c_18 e
example : tests check_43fe1e81f13c_18 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第二条（节选）　省人民代表大会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，深刻领悟“两个确立”的决定性意义，增强“四个意识”、坚定“四个自信”、做到“两个维护”，依照宪法和法律规定行使职权。
转引依据与办理记录
-/
def check_d63fdf5fb53d_2 : Rule :=
  ⟨"省人民代表大会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，深刻领悟“两个确立”的决定性意义，增强“四个意识”、坚定“四个自信”、做到“两个维护”，", "宪法和法律规定", "行使职权", .direct⟩
theorem rule_d63fdf5fb53d_2 (e : Evidence) :
    documented check_d63fdf5fb53d_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_d63fdf5fb53d_2.matter = .yes ∧
      e.identified check_d63fdf5fb53d_2.basis = .yes ∧ e.fits check_d63fdf5fb53d_2.matter check_d63fdf5fb53d_2.basis = .yes ∧
      condition check_d63fdf5fb53d_2.mode e = true ∧ e.performed check_d63fdf5fb53d_2.basis check_d63fdf5fb53d_2.action = .yes :=
  documented_iff check_d63fdf5fb53d_2 e
example : tests check_d63fdf5fb53d_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《吉林省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c14d116d0584
原文节选
第六条（节选）　公证协会是公证行业的自律性组织，依照公证法和协会章程开展活动，对公证机构和公证员的执业活动进行监督。
转引依据与办理记录
-/
def check_250f28f7f8c9_6 : Rule :=
  ⟨"公证协会是公证行业的自律性组织，", "公证法和协会章程", "开展活动，对公证机构和公证员的执业活动进行监督", .direct⟩
theorem rule_250f28f7f8c9_6 (e : Evidence) :
    documented check_250f28f7f8c9_6 e = true ↔ e.sameVersion = true ∧ e.inScope check_250f28f7f8c9_6.matter = .yes ∧
      e.identified check_250f28f7f8c9_6.basis = .yes ∧ e.fits check_250f28f7f8c9_6.matter check_250f28f7f8c9_6.basis = .yes ∧
      condition check_250f28f7f8c9_6.mode e = true ∧ e.performed check_250f28f7f8c9_6.basis check_250f28f7f8c9_6.action = .yes :=
  documented_iff check_250f28f7f8c9_6 e
example : tests check_250f28f7f8c9_6 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《吉林省农村土地承包经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea4c0029c5
原文节选
第三十六条（节选）　仲裁委员会及仲裁庭人员组成、仲裁案件的申请、受理、开庭、裁决、执行等参照《中华人民共和国仲裁法》执行。
参照依据与可比性记录
-/
def check_a225ee1f527c_36 : Rule :=
  ⟨"仲裁委员会及仲裁庭人员组成、仲裁案件的申请、受理、开庭、裁决、执行等", "《中华人民共和国仲裁法》", "执行", .reference⟩
theorem rule_a225ee1f527c_36 (e : Evidence) :
    documented check_a225ee1f527c_36 e = true ↔ e.sameVersion = true ∧ e.inScope check_a225ee1f527c_36.matter = .yes ∧
      e.identified check_a225ee1f527c_36.basis = .yes ∧ e.fits check_a225ee1f527c_36.matter check_a225ee1f527c_36.basis = .yes ∧
      condition check_a225ee1f527c_36.mode e = true ∧ e.performed check_a225ee1f527c_36.basis check_a225ee1f527c_36.action = .yes :=
  documented_iff check_a225ee1f527c_36 e
example : tests check_a225ee1f527c_36 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《吉林省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f61ffdc6fde
原文节选
第五条（节选）　劳动保障监察员由其所在地人民政府劳动保障主管部门按照规定的条件选任，并由省人民政府劳动保障主管部门统一核发《中华人民共和国劳动保障监察证》。
转引依据与办理记录
-/
def check_83574a9fca6b_5 : Rule :=
  ⟨"劳动保障监察员由其所在地人民政府劳动保障主管部门", "规定的条件", "选任，并由省人民政府劳动保障主管部门统一核发《中华人民共和国劳动保障监察证》", .direct⟩
theorem rule_83574a9fca6b_5 (e : Evidence) :
    documented check_83574a9fca6b_5 e = true ↔ e.sameVersion = true ∧ e.inScope check_83574a9fca6b_5.matter = .yes ∧
      e.identified check_83574a9fca6b_5.basis = .yes ∧ e.fits check_83574a9fca6b_5.matter check_83574a9fca6b_5.basis = .yes ∧
      condition check_83574a9fca6b_5.mode e = true ∧ e.performed check_83574a9fca6b_5.basis check_83574a9fca6b_5.action = .yes :=
  documented_iff check_83574a9fca6b_5 e
example : tests check_83574a9fca6b_5 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《吉林省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c8859c534c34
原文节选
第四条（节选）　人大常委会坚持以习近平新时代中国特色社会主义思想为指导，贯彻习近平法治思想，坚持党的领导、人民当家作主、依法治国有机统一，坚持有件必备、有备必审、有错必纠，依照法定权限和程序开展规范性文件备案审查工作，保证党中央决策部署贯彻落实，保障宪法和法律实施，保护公民、法人和其他组织的合法权益，维护国家法制统一。
转引依据与办理记录
-/
def check_cb0b626188a9_4 : Rule :=
  ⟨"人大常委会坚持以习近平新时代中国特色社会主义思想为指导，贯彻习近平法治思想，坚持党的领导、人民当家作主、依法治国有机统一，坚持有件必备、有备必审、有错必纠，", "法定权限和程序", "开展规范性文件备案审查工作，保证党中央决策部署贯彻落实，保障宪法和法律实施，保护公民、法人和其他组织的合法权益，维护国家法制统一", .direct⟩
theorem rule_cb0b626188a9_4 (e : Evidence) :
    documented check_cb0b626188a9_4 e = true ↔ e.sameVersion = true ∧ e.inScope check_cb0b626188a9_4.matter = .yes ∧
      e.identified check_cb0b626188a9_4.basis = .yes ∧ e.fits check_cb0b626188a9_4.matter check_cb0b626188a9_4.basis = .yes ∧
      condition check_cb0b626188a9_4.mode e = true ∧ e.performed check_cb0b626188a9_4.basis check_cb0b626188a9_4.action = .yes :=
  documented_iff check_cb0b626188a9_4 e
example : tests check_cb0b626188a9_4 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《吉林省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c8859c534c34
原文节选
第十七条（节选）　人大常委会按照有备必审的要求完善审查工作机制，细化审查内容，规范审查程序，综合运用主动审查、依申请审查、移送审查、专项审查和联合审查等方式，依法对规范性文件开展审查。
转引依据与办理记录
-/
def check_cb0b626188a9_17 : Rule :=
  ⟨"人大常委会", "有备必审的要求", "完善审查工作机制，细化审查内容，规范审查程序，综合运用主动审查、依申请审查、移送审查、专项审查和联合审查等方式，依法对规范性文件开展审查", .direct⟩
theorem rule_cb0b626188a9_17 (e : Evidence) :
    documented check_cb0b626188a9_17 e = true ↔ e.sameVersion = true ∧ e.inScope check_cb0b626188a9_17.matter = .yes ∧
      e.identified check_cb0b626188a9_17.basis = .yes ∧ e.fits check_cb0b626188a9_17.matter check_cb0b626188a9_17.basis = .yes ∧
      condition check_cb0b626188a9_17.mode e = true ∧ e.performed check_cb0b626188a9_17.basis check_cb0b626188a9_17.action = .yes :=
  documented_iff check_cb0b626188a9_17 e
example : tests check_cb0b626188a9_17 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文节选
第五十七条（节选）　具体管理和处置规定由市（州）、县（市）人民政府依照有关法律、法规制定。
转引依据与办理记录
-/
def check_818527fe48c0_57 : Rule :=
  ⟨"具体管理和处置规定由市（州）、县（市）人民政府", "有关法律、法规", "制定", .direct⟩
theorem rule_818527fe48c0_57 (e : Evidence) :
    documented check_818527fe48c0_57 e = true ↔ e.sameVersion = true ∧ e.inScope check_818527fe48c0_57.matter = .yes ∧
      e.identified check_818527fe48c0_57.basis = .yes ∧ e.fits check_818527fe48c0_57.matter check_818527fe48c0_57.basis = .yes ∧
      condition check_818527fe48c0_57.mode e = true ∧ e.performed check_818527fe48c0_57.basis check_818527fe48c0_57.action = .yes :=
  documented_iff check_818527fe48c0_57 e
example : tests check_818527fe48c0_57 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第八十六条（节选）　地方政府规章的制定，依照有关法律、行政法规执行。
转引依据与办理记录
-/
def check_cd18224d19e5_86 : Rule :=
  ⟨"地方政府规章的制定，", "有关法律、行政法规", "执行", .direct⟩
theorem rule_cd18224d19e5_86 (e : Evidence) :
    documented check_cd18224d19e5_86 e = true ↔ e.sameVersion = true ∧ e.inScope check_cd18224d19e5_86.matter = .yes ∧
      e.identified check_cd18224d19e5_86.basis = .yes ∧ e.fits check_cd18224d19e5_86.matter check_cd18224d19e5_86.basis = .yes ∧
      condition check_cd18224d19e5_86.mode e = true ∧ e.performed check_cd18224d19e5_86.basis check_cd18224d19e5_86.action = .yes :=
  documented_iff check_cd18224d19e5_86 e
example : tests check_cd18224d19e5_86 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《吉林省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017738cd39d242fb
原文节选
第四十三条（节选）　其他违反本条例规定的行为，法律、行政法规已规定法律责任的，依照其规定执行。
转引依据与办理记录
-/
def check_60fdad97aa85_43 : Rule :=
  ⟨"其他违反本条例规定的行为，法律、行政法规已规定法律责任的，", "其规定", "执行", .direct⟩
theorem rule_60fdad97aa85_43 (e : Evidence) :
    documented check_60fdad97aa85_43 e = true ↔ e.sameVersion = true ∧ e.inScope check_60fdad97aa85_43.matter = .yes ∧
      e.identified check_60fdad97aa85_43.basis = .yes ∧ e.fits check_60fdad97aa85_43.matter check_60fdad97aa85_43.basis = .yes ∧
      condition check_60fdad97aa85_43.mode e = true ∧ e.performed check_60fdad97aa85_43.basis check_60fdad97aa85_43.action = .yes :=
  documented_iff check_60fdad97aa85_43 e
example : tests check_60fdad97aa85_43 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《吉林省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128804ac93a10
原文节选
第十六条（节选）　侨眷及其子女在报考省属各类学校和参加劳动就业文化考核时，可参照本规定给予照顾。
参照依据与可比性记录
-/
def check_76896c41a232_16 : Rule :=
  ⟨"侨眷及其子女在报考省属各类学校和参加劳动就业文化考核时，可", "本规定", "给予照顾", .reference⟩
theorem rule_76896c41a232_16 (e : Evidence) :
    documented check_76896c41a232_16 e = true ↔ e.sameVersion = true ∧ e.inScope check_76896c41a232_16.matter = .yes ∧
      e.identified check_76896c41a232_16.basis = .yes ∧ e.fits check_76896c41a232_16.matter check_76896c41a232_16.basis = .yes ∧
      condition check_76896c41a232_16.mode e = true ∧ e.performed check_76896c41a232_16.basis check_76896c41a232_16.action = .yes :=
  documented_iff check_76896c41a232_16 e
example : tests check_76896c41a232_16 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《吉林省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f63dd936ff4
原文节选
第二十一条（节选）　民族乡（镇）的名称中包括两个少数民族名称的，其顺序按照人口比例由多至少排列。
转引依据与办理记录
-/
def check_510bd08061f5_21 : Rule :=
  ⟨"民族乡（镇）的名称中包括两个少数民族名称的，其顺序", "人口比例", "由多至少排列", .direct⟩
theorem rule_510bd08061f5_21 (e : Evidence) :
    documented check_510bd08061f5_21 e = true ↔ e.sameVersion = true ∧ e.inScope check_510bd08061f5_21.matter = .yes ∧
      e.identified check_510bd08061f5_21.basis = .yes ∧ e.fits check_510bd08061f5_21.matter check_510bd08061f5_21.basis = .yes ∧
      condition check_510bd08061f5_21.mode e = true ∧ e.performed check_510bd08061f5_21.basis check_510bd08061f5_21.action = .yes :=
  documented_iff check_510bd08061f5_21 e
example : tests check_510bd08061f5_21 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第五十六条（节选）　执业兽医在诊疗、经营活动中违反有关规定，由县级以上人民政府畜牧兽医主管部门按照国务院农业农村主管部门有关规定处理。
转引依据与办理记录
-/
def check_788e56ce49a4_56 : Rule :=
  ⟨"执业兽医在诊疗、经营活动中违反有关规定，由县级以上人民政府畜牧兽医主管部门", "国务院农业农村主管部门有关规定", "处理", .direct⟩
theorem rule_788e56ce49a4_56 (e : Evidence) :
    documented check_788e56ce49a4_56 e = true ↔ e.sameVersion = true ∧ e.inScope check_788e56ce49a4_56.matter = .yes ∧
      e.identified check_788e56ce49a4_56.basis = .yes ∧ e.fits check_788e56ce49a4_56.matter check_788e56ce49a4_56.basis = .yes ∧
      condition check_788e56ce49a4_56.mode e = true ∧ e.performed check_788e56ce49a4_56.basis check_788e56ce49a4_56.action = .yes :=
  documented_iff check_788e56ce49a4_56 e
example : tests check_788e56ce49a4_56 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《吉林省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285660bc15b6
原文节选
第十七条（节选）　城镇非农业户口居民在村镇规划区内需要使用集体所有的土地建住宅的，应当经其所在单位或者居民委员会同意后，依照前款第（一）项规定的审批程序办理。
转引依据与办理记录
-/
def check_19385eb33238_17 : Rule :=
  ⟨"城镇非农业户口居民在村镇规划区内需要使用集体所有的土地建住宅的，应当经其所在单位或者居民委员会同意后，", "前款第（一）项规定的审批程序", "办理", .direct⟩
theorem rule_19385eb33238_17 (e : Evidence) :
    documented check_19385eb33238_17 e = true ↔ e.sameVersion = true ∧ e.inScope check_19385eb33238_17.matter = .yes ∧
      e.identified check_19385eb33238_17.basis = .yes ∧ e.fits check_19385eb33238_17.matter check_19385eb33238_17.basis = .yes ∧
      condition check_19385eb33238_17.mode e = true ∧ e.performed check_19385eb33238_17.basis check_19385eb33238_17.action = .yes :=
  documented_iff check_19385eb33238_17 e
example : tests check_19385eb33238_17 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《吉林省河湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bbaa9e8ae2cee
原文节选
第三十九条（节选）　村级河湖长有前款规定行为之一的，按照其与乡镇人民政府、街道办事处约定承担相应责任。
转引依据与办理记录
-/
def check_9a0e18412545_39 : Rule :=
  ⟨"村级河湖长有前款规定行为之一的，", "其与乡镇人民政府、街道办事处约定", "承担相应责任", .direct⟩
theorem rule_9a0e18412545_39 (e : Evidence) :
    documented check_9a0e18412545_39 e = true ↔ e.sameVersion = true ∧ e.inScope check_9a0e18412545_39.matter = .yes ∧
      e.identified check_9a0e18412545_39.basis = .yes ∧ e.fits check_9a0e18412545_39.matter check_9a0e18412545_39.basis = .yes ∧
      condition check_9a0e18412545_39.mode e = true ∧ e.performed check_9a0e18412545_39.basis check_9a0e18412545_39.action = .yes :=
  documented_iff check_9a0e18412545_39 e
example : tests check_9a0e18412545_39 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第九十八条（节选）　专项维修资金的使用，仅涉及单元（栋）业主共有和共同管理权利事项的，可以根据维修范围，由该单元（栋）的业主共同决定。
转引依据与办理记录
-/
def check_98bb4f2a7df6_98 : Rule :=
  ⟨"专项维修资金的使用，仅涉及单元（栋）业主共有和共同管理权利事项的，可以", "维修范围", "由该单元（栋）的业主共同决定", .direct⟩
theorem rule_98bb4f2a7df6_98 (e : Evidence) :
    documented check_98bb4f2a7df6_98 e = true ↔ e.sameVersion = true ∧ e.inScope check_98bb4f2a7df6_98.matter = .yes ∧
      e.identified check_98bb4f2a7df6_98.basis = .yes ∧ e.fits check_98bb4f2a7df6_98.matter check_98bb4f2a7df6_98.basis = .yes ∧
      condition check_98bb4f2a7df6_98.mode e = true ∧ e.performed check_98bb4f2a7df6_98.basis check_98bb4f2a7df6_98.action = .yes :=
  documented_iff check_98bb4f2a7df6_98 e
example : tests check_98bb4f2a7df6_98 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《吉林省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184172cb17335c7
原文节选
第二十四条（节选）　其他违反本条例规定的行为，法律、行政法规已规定法律责任的，依照其规定执行。
转引依据与办理记录
-/
def check_470db5baf8b0_24 : Rule :=
  ⟨"其他违反本条例规定的行为，法律、行政法规已规定法律责任的，", "其规定", "执行", .direct⟩
theorem rule_470db5baf8b0_24 (e : Evidence) :
    documented check_470db5baf8b0_24 e = true ↔ e.sameVersion = true ∧ e.inScope check_470db5baf8b0_24.matter = .yes ∧
      e.identified check_470db5baf8b0_24.basis = .yes ∧ e.fits check_470db5baf8b0_24.matter check_470db5baf8b0_24.basis = .yes ∧
      condition check_470db5baf8b0_24.mode e = true ∧ e.performed check_470db5baf8b0_24.basis check_470db5baf8b0_24.action = .yes :=
  documented_iff check_470db5baf8b0_24 e
example : tests check_470db5baf8b0_24 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《吉林省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d8081191
原文节选
第十二条（节选）　县以上科协机关工作人员，参照国家公务员制度进行管理。
参照依据与可比性记录
-/
def check_574836463789_12 : Rule :=
  ⟨"县以上科协机关工作人员，", "国家公务员制度", "进行管理", .reference⟩
theorem rule_574836463789_12 (e : Evidence) :
    documented check_574836463789_12 e = true ↔ e.sameVersion = true ∧ e.inScope check_574836463789_12.matter = .yes ∧
      e.identified check_574836463789_12.basis = .yes ∧ e.fits check_574836463789_12.matter check_574836463789_12.basis = .yes ∧
      condition check_574836463789_12.mode e = true ∧ e.performed check_574836463789_12.basis check_574836463789_12.action = .yes :=
  documented_iff check_574836463789_12 e
example : tests check_574836463789_12 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《吉林省绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d9ae8c388f
原文节选
第三十三条（节选）　（一）违反本条例第十一条规定的，按照国家和省有关法律、法规规定给予处理。
转引依据与办理记录
-/
def check_7d0bac280339_33 : Rule :=
  ⟨"（一）违反本条例第十一条规定的，", "国家和省有关法律、法规规定", "给予处理", .direct⟩
theorem rule_7d0bac280339_33 (e : Evidence) :
    documented check_7d0bac280339_33 e = true ↔ e.sameVersion = true ∧ e.inScope check_7d0bac280339_33.matter = .yes ∧
      e.identified check_7d0bac280339_33.basis = .yes ∧ e.fits check_7d0bac280339_33.matter check_7d0bac280339_33.basis = .yes ∧
      condition check_7d0bac280339_33.mode e = true ∧ e.performed check_7d0bac280339_33.basis check_7d0bac280339_33.action = .yes :=
  documented_iff check_7d0bac280339_33 e
example : tests check_7d0bac280339_33 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《长春经济技术开发区劳动管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f26a4b323c
原文节选
第十二条（节选）　开发区内的企业违反和解除劳动合同，应按照国家有关规定，给予劳动者经济补偿。
转引依据与办理记录
-/
def check_c55ebd8bb030_12 : Rule :=
  ⟨"开发区内的企业违反和解除劳动合同，应", "国家有关规定", "给予劳动者经济补偿", .direct⟩
theorem rule_c55ebd8bb030_12 (e : Evidence) :
    documented check_c55ebd8bb030_12 e = true ↔ e.sameVersion = true ∧ e.inScope check_c55ebd8bb030_12.matter = .yes ∧
      e.identified check_c55ebd8bb030_12.basis = .yes ∧ e.fits check_c55ebd8bb030_12.matter check_c55ebd8bb030_12.basis = .yes ∧
      condition check_c55ebd8bb030_12.mode e = true ∧ e.performed check_c55ebd8bb030_12.basis check_c55ebd8bb030_12.action = .yes :=
  documented_iff check_c55ebd8bb030_12 e
example : tests check_c55ebd8bb030_12 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
