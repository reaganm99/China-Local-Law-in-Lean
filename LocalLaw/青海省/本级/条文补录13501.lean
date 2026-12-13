import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《青海省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01893f3eb5cf7e2b
原文节选
第三条（节选）　常务委员会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，依照宪法和法律规定行使职权。
转引依据与办理记录
-/
def check_07c7abefa00e_3 : Rule :=
  ⟨"常务委员会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，", "宪法和法律规定", "行使职权", .direct⟩
theorem rule_07c7abefa00e_3 (e : Evidence) :
    documented check_07c7abefa00e_3 e = true ↔ e.sameVersion = true ∧ e.inScope check_07c7abefa00e_3.matter = .yes ∧
      e.identified check_07c7abefa00e_3.basis = .yes ∧ e.fits check_07c7abefa00e_3.matter check_07c7abefa00e_3.basis = .yes ∧
      condition check_07c7abefa00e_3.mode e = true ∧ e.performed check_07c7abefa00e_3.basis check_07c7abefa00e_3.action = .yes :=
  documented_iff check_07c7abefa00e_3 e
example : tests check_07c7abefa00e_3 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《青海省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128930bd749a4
原文节选
第七条（节选）　省人大常委会讨论、决定重大事项，按照有关法律、法规和省人大常委会议事规则规定的程序进行。
转引依据与办理记录
-/
def check_cd7700c51e5c_7 : Rule :=
  ⟨"省人大常委会讨论、决定重大事项，", "有关法律、法规和省人大常委会议事规则规定的程序", "进行", .direct⟩
theorem rule_cd7700c51e5c_7 (e : Evidence) :
    documented check_cd7700c51e5c_7 e = true ↔ e.sameVersion = true ∧ e.inScope check_cd7700c51e5c_7.matter = .yes ∧
      e.identified check_cd7700c51e5c_7.basis = .yes ∧ e.fits check_cd7700c51e5c_7.matter check_cd7700c51e5c_7.basis = .yes ∧
      condition check_cd7700c51e5c_7.mode e = true ∧ e.performed check_cd7700c51e5c_7.basis check_cd7700c51e5c_7.action = .yes :=
  documented_iff check_cd7700c51e5c_7 e
example : tests check_cd7700c51e5c_7 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《青海省人民政府向省人大常委会报告国有资产管理情况的实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df814f744295
原文节选
第十二条（节选）　其他各类专项报告的报告重点参照上述要求确定。
参照依据与可比性记录
-/
def check_cf03917619ca_12 : Rule :=
  ⟨"其他各类专项报告的报告重点", "上述要求", "确定", .reference⟩
theorem rule_cf03917619ca_12 (e : Evidence) :
    documented check_cf03917619ca_12 e = true ↔ e.sameVersion = true ∧ e.inScope check_cf03917619ca_12.matter = .yes ∧
      e.identified check_cf03917619ca_12.basis = .yes ∧ e.fits check_cf03917619ca_12.matter check_cf03917619ca_12.basis = .yes ∧
      condition check_cf03917619ca_12.mode e = true ∧ e.performed check_cf03917619ca_12.basis check_cf03917619ca_12.action = .yes :=
  documented_iff check_cf03917619ca_12 e
example : tests check_cf03917619ca_12 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《青海省人民政府向省人大常委会报告国有资产管理情况的实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df814f744295
原文节选
第十三条（节选）　市（州）人民政府应按照省人民政府规定的时间、要求，将本地区国有资产管理情况报省人民政府汇总，省人民政府编写并向省人大常委会报告全省和省级国有资产管理情况。
转引依据与办理记录
-/
def check_cf03917619ca_13 : Rule :=
  ⟨"市（州）人民政府应", "省人民政府规定的时间、要求", "将本地区国有资产管理情况报省人民政府汇总，省人民政府编写并向省人大常委会报告全省和省级国有资产管理情况", .direct⟩
theorem rule_cf03917619ca_13 (e : Evidence) :
    documented check_cf03917619ca_13 e = true ↔ e.sameVersion = true ∧ e.inScope check_cf03917619ca_13.matter = .yes ∧
      e.identified check_cf03917619ca_13.basis = .yes ∧ e.fits check_cf03917619ca_13.matter check_cf03917619ca_13.basis = .yes ∧
      condition check_cf03917619ca_13.mode e = true ∧ e.performed check_cf03917619ca_13.basis check_cf03917619ca_13.action = .yes :=
  documented_iff check_cf03917619ca_13 e
example : tests check_cf03917619ca_13 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《青海省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f62a5e45c66
原文节选
第四条（节选）　人民代表大会常务委员会坚持以习近平新时代中国特色社会主义思想为指导，贯彻习近平法治思想，坚持党的领导、人民当家作主、依法治国有机统一，坚持有件必备、有备必审、有错必纠，依照法定权限和程序开展规范性文件备案审查工作，促进制定机关提高规范性文件质量，保证党中央决策部署贯彻落实，保障宪法和法律实施，保护公民、法人和其他组织的合法权益，维护国家法制统一。
转引依据与办理记录
-/
def check_b29b9a103b77_4 : Rule :=
  ⟨"人民代表大会常务委员会坚持以习近平新时代中国特色社会主义思想为指导，贯彻习近平法治思想，坚持党的领导、人民当家作主、依法治国有机统一，坚持有件必备、有备必审、有错必纠，", "法定权限和程序", "开展规范性文件备案审查工作，促进制定机关提高规范性文件质量，保证党中央决策部署贯彻落实，保障宪法和法律实施，保护公民、法人和其他组织的合法权益，维护国家法制统一", .direct⟩
theorem rule_b29b9a103b77_4 (e : Evidence) :
    documented check_b29b9a103b77_4 e = true ↔ e.sameVersion = true ∧ e.inScope check_b29b9a103b77_4.matter = .yes ∧
      e.identified check_b29b9a103b77_4.basis = .yes ∧ e.fits check_b29b9a103b77_4.matter check_b29b9a103b77_4.basis = .yes ∧
      condition check_b29b9a103b77_4.mode e = true ∧ e.performed check_b29b9a103b77_4.basis check_b29b9a103b77_4.action = .yes :=
  documented_iff check_b29b9a103b77_4 e
example : tests check_b29b9a103b77_4 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《青海省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f62a5e45c66
原文节选
第十六条（节选）　县级以上人民代表大会常务委员会按照有备必审的要求完善审查工作机制，细化审查重点和内容，规范审查程序，综合运用主动审查、依申请审查、移送审查、专项审查和联合审查等方式，依法对规范性文件开展审查。
转引依据与办理记录
-/
def check_b29b9a103b77_16 : Rule :=
  ⟨"县级以上人民代表大会常务委员会", "有备必审的要求", "完善审查工作机制，细化审查重点和内容，规范审查程序，综合运用主动审查、依申请审查、移送审查、专项审查和联合审查等方式，依法对规范性文件开展审查", .direct⟩
theorem rule_b29b9a103b77_16 (e : Evidence) :
    documented check_b29b9a103b77_16 e = true ↔ e.sameVersion = true ∧ e.inScope check_b29b9a103b77_16.matter = .yes ∧
      e.identified check_b29b9a103b77_16.basis = .yes ∧ e.fits check_b29b9a103b77_16.matter check_b29b9a103b77_16.basis = .yes ∧
      condition check_b29b9a103b77_16.mode e = true ∧ e.performed check_b29b9a103b77_16.basis check_b29b9a103b77_16.action = .yes :=
  documented_iff check_b29b9a103b77_16 e
example : tests check_b29b9a103b77_16 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《青海省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f071755b80401
原文节选
第二十六条（节选）　农村村民住宅用地涉及占用未利用地转为建设用地的，参照上述规定执行。
参照依据与可比性记录
-/
def check_97e01ac587f5_26 : Rule :=
  ⟨"农村村民住宅用地涉及占用未利用地转为建设用地的，", "上述规定", "执行", .reference⟩
theorem rule_97e01ac587f5_26 (e : Evidence) :
    documented check_97e01ac587f5_26 e = true ↔ e.sameVersion = true ∧ e.inScope check_97e01ac587f5_26.matter = .yes ∧
      e.identified check_97e01ac587f5_26.basis = .yes ∧ e.fits check_97e01ac587f5_26.matter check_97e01ac587f5_26.basis = .yes ∧
      condition check_97e01ac587f5_26.mode e = true ∧ e.performed check_97e01ac587f5_26.basis check_97e01ac587f5_26.action = .yes :=
  documented_iff check_97e01ac587f5_26 e
example : tests check_97e01ac587f5_26 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第五十五条（节选）　常务委员会的规范性文件备案审查工作，依照青海省人民代表大会常务委员会有关规范性文件备案审查方面的地方性法规进行。
转引依据与办理记录
-/
def check_29cdf146ee94_55 : Rule :=
  ⟨"常务委员会的规范性文件备案审查工作，", "青海省人民代表大会常务委员会有关规范性文件备案审查方面的地方性法规", "进行", .direct⟩
theorem rule_29cdf146ee94_55 (e : Evidence) :
    documented check_29cdf146ee94_55 e = true ↔ e.sameVersion = true ∧ e.inScope check_29cdf146ee94_55.matter = .yes ∧
      e.identified check_29cdf146ee94_55.basis = .yes ∧ e.fits check_29cdf146ee94_55.matter check_29cdf146ee94_55.basis = .yes ∧
      condition check_29cdf146ee94_55.mode e = true ∧ e.performed check_29cdf146ee94_55.basis check_29cdf146ee94_55.action = .yes :=
  documented_iff check_29cdf146ee94_55 e
example : tests check_29cdf146ee94_55 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文节选
第七十四条（节选）　违反道路交通安全法律、法规的其他行为，依照《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》等有关法律、法规的规定处理。
转引依据与办理记录
-/
def check_066e86fbdc3a_74 : Rule :=
  ⟨"违反道路交通安全法律、法规的其他行为，", "《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》等有关法律、法规的规定", "处理", .direct⟩
theorem rule_066e86fbdc3a_74 (e : Evidence) :
    documented check_066e86fbdc3a_74 e = true ↔ e.sameVersion = true ∧ e.inScope check_066e86fbdc3a_74.matter = .yes ∧
      e.identified check_066e86fbdc3a_74.basis = .yes ∧ e.fits check_066e86fbdc3a_74.matter check_066e86fbdc3a_74.basis = .yes ∧
      condition check_066e86fbdc3a_74.mode e = true ∧ e.performed check_066e86fbdc3a_74.basis check_066e86fbdc3a_74.action = .yes :=
  documented_iff check_066e86fbdc3a_74 e
example : tests check_066e86fbdc3a_74 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《青海省实行国家工作人员宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f3bfd587919
原文节选
第九条（节选）　宣誓的具体组织办法和程序，可结合实际参照本办法执行。
参照依据与可比性记录
-/
def check_5b031be392b9_9 : Rule :=
  ⟨"宣誓的具体组织办法和程序，可结合实际", "本办法", "执行", .reference⟩
theorem rule_5b031be392b9_9 (e : Evidence) :
    documented check_5b031be392b9_9 e = true ↔ e.sameVersion = true ∧ e.inScope check_5b031be392b9_9.matter = .yes ∧
      e.identified check_5b031be392b9_9.basis = .yes ∧ e.fits check_5b031be392b9_9.matter check_5b031be392b9_9.basis = .yes ∧
      condition check_5b031be392b9_9.mode e = true ∧ e.performed check_5b031be392b9_9.basis check_5b031be392b9_9.action = .yes :=
  documented_iff check_5b031be392b9_9 e
example : tests check_5b031be392b9_9 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《青海省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d678e1c9d
原文节选
第九条（节选）　县及县以上科协机关的工作人员，参照《中华人民共和国公务员法》进行管理。
参照依据与可比性记录
-/
def check_9bed4676d564_9 : Rule :=
  ⟨"县及县以上科协机关的工作人员，", "《中华人民共和国公务员法》", "进行管理", .reference⟩
theorem rule_9bed4676d564_9 (e : Evidence) :
    documented check_9bed4676d564_9 e = true ↔ e.sameVersion = true ∧ e.inScope check_9bed4676d564_9.matter = .yes ∧
      e.identified check_9bed4676d564_9.basis = .yes ∧ e.fits check_9bed4676d564_9.matter check_9bed4676d564_9.basis = .yes ∧
      condition check_9bed4676d564_9.mode e = true ∧ e.performed check_9bed4676d564_9.basis check_9bed4676d564_9.action = .yes :=
  documented_iff check_9bed4676d564_9 e
example : tests check_9bed4676d564_9 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《青海省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc1ce114030c
原文节选
第三十九条（节选）　县级以上人民代表大会常务委员会结合本级人民代表大会财政经济委员会的审查结果报告、本级人民政府上一年度预算执行和其他财政收支的审计工作报告以及财政绩效评价报告，根据预算法第七十九条规定的重点审查内容，对决算草案和决算报告进行审查。
转引依据与办理记录
-/
def check_0da8de37db15_39 : Rule :=
  ⟨"县级以上人民代表大会常务委员会结合本级人民代表大会财政经济委员会的审查结果报告、本级人民政府上一年度预算执行和其他财政收支的审计工作报告以及财政绩效评价报告，", "预算法第七十九条规定的重点审查内容", "对决算草案和决算报告进行审查", .direct⟩
theorem rule_0da8de37db15_39 (e : Evidence) :
    documented check_0da8de37db15_39 e = true ↔ e.sameVersion = true ∧ e.inScope check_0da8de37db15_39.matter = .yes ∧
      e.identified check_0da8de37db15_39.basis = .yes ∧ e.fits check_0da8de37db15_39.matter check_0da8de37db15_39.basis = .yes ∧
      condition check_0da8de37db15_39.mode e = true ∧ e.performed check_0da8de37db15_39.basis check_0da8de37db15_39.action = .yes :=
  documented_iff check_0da8de37db15_39 e
example : tests check_0da8de37db15_39 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
