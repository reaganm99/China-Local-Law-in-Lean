import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第三十九条（节选）　市场准入负面清单按照国家有关规定执行。
转引依据与办理记录
-/
def check_d28d182bb973_39 : Rule :=
  ⟨"市场准入负面清单", "国家有关规定", "执行", .direct⟩
theorem rule_d28d182bb973_39 (e : Evidence) :
    documented check_d28d182bb973_39 e = true ↔ e.sameVersion = true ∧ e.inScope check_d28d182bb973_39.matter = .yes ∧
      e.identified check_d28d182bb973_39.basis = .yes ∧ e.fits check_d28d182bb973_39.matter check_d28d182bb973_39.basis = .yes ∧
      condition check_d28d182bb973_39.mode e = true ∧ e.performed check_d28d182bb973_39.basis check_d28d182bb973_39.action = .yes :=
  documented_iff check_d28d182bb973_39 e
example : tests check_d28d182bb973_39 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第五十六条（节选）　自治区人民政府可以依据本条例制定具体实施办法。
转引依据与办理记录
-/
def check_d28d182bb973_56 : Rule :=
  ⟨"自治区人民政府可以", "本条例", "制定具体实施办法", .direct⟩
theorem rule_d28d182bb973_56 (e : Evidence) :
    documented check_d28d182bb973_56 e = true ↔ e.sameVersion = true ∧ e.inScope check_d28d182bb973_56.matter = .yes ∧
      e.identified check_d28d182bb973_56.basis = .yes ∧ e.fits check_d28d182bb973_56.matter check_d28d182bb973_56.basis = .yes ∧
      condition check_d28d182bb973_56.mode e = true ∧ e.performed check_d28d182bb973_56.basis check_d28d182bb973_56.action = .yes :=
  documented_iff check_d28d182bb973_56 e
example : tests check_d28d182bb973_56 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西北部湾经济区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174423586e403ac
原文节选
第三十三条（节选）　对于符合条件的创新创业载体，按照有关规定给予税收优惠和财政支持。
转引依据与办理记录
-/
def check_2448ebc1a6ee_33 : Rule :=
  ⟨"对于符合条件的创新创业载体，", "有关规定", "给予税收优惠和财政支持", .direct⟩
theorem rule_2448ebc1a6ee_33 (e : Evidence) :
    documented check_2448ebc1a6ee_33 e = true ↔ e.sameVersion = true ∧ e.inScope check_2448ebc1a6ee_33.matter = .yes ∧
      e.identified check_2448ebc1a6ee_33.basis = .yes ∧ e.fits check_2448ebc1a6ee_33.matter check_2448ebc1a6ee_33.basis = .yes ∧
      condition check_2448ebc1a6ee_33.mode e = true ∧ e.performed check_2448ebc1a6ee_33.basis check_2448ebc1a6ee_33.action = .yes :=
  documented_iff check_2448ebc1a6ee_33 e
example : tests check_2448ebc1a6ee_33 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621
原文节选
第三十三条（节选）　全部或者部分利用财政性资金以及国有资本购置、建设的科研设施设备，应当按照国家和自治区有关规定向中小企业开放。
转引依据与办理记录
-/
def check_1d5c2d7c2c8b_33 : Rule :=
  ⟨"全部或者部分利用财政性资金以及国有资本购置、建设的科研设施设备，应当", "国家和自治区有关规定", "向中小企业开放", .direct⟩
theorem rule_1d5c2d7c2c8b_33 (e : Evidence) :
    documented check_1d5c2d7c2c8b_33 e = true ↔ e.sameVersion = true ∧ e.inScope check_1d5c2d7c2c8b_33.matter = .yes ∧
      e.identified check_1d5c2d7c2c8b_33.basis = .yes ∧ e.fits check_1d5c2d7c2c8b_33.matter check_1d5c2d7c2c8b_33.basis = .yes ∧
      condition check_1d5c2d7c2c8b_33.mode e = true ∧ e.performed check_1d5c2d7c2c8b_33.basis check_1d5c2d7c2c8b_33.action = .yes :=
  documented_iff check_1d5c2d7c2c8b_33 e
example : tests check_1d5c2d7c2c8b_33 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c
原文节选
第七条（节选）　代表名额和代表产生办法依照《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》和《广西壮族自治区各级人民代表大会选举实施细则》的规定执行。
转引依据与办理记录
-/
def check_d4a1151fe19d_7 : Rule :=
  ⟨"代表名额和代表产生办法", "《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》和《广西壮族自治区各级人民代表大会选举实施细则》的规定", "执行", .direct⟩
theorem rule_d4a1151fe19d_7 (e : Evidence) :
    documented check_d4a1151fe19d_7 e = true ↔ e.sameVersion = true ∧ e.inScope check_d4a1151fe19d_7.matter = .yes ∧
      e.identified check_d4a1151fe19d_7.basis = .yes ∧ e.fits check_d4a1151fe19d_7.matter check_d4a1151fe19d_7.basis = .yes ∧
      condition check_d4a1151fe19d_7.mode e = true ∧ e.performed check_d4a1151fe19d_7.basis check_d4a1151fe19d_7.action = .yes :=
  documented_iff check_d4a1151fe19d_7 e
example : tests check_d4a1151fe19d_7 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c
原文节选
第二十七条（节选）　对补选产生的代表，依照前款的规定进行代表资格审查。
转引依据与办理记录
-/
def check_d4a1151fe19d_27 : Rule :=
  ⟨"对补选产生的代表，", "前款的规定", "进行代表资格审查", .direct⟩
theorem rule_d4a1151fe19d_27 (e : Evidence) :
    documented check_d4a1151fe19d_27 e = true ↔ e.sameVersion = true ∧ e.inScope check_d4a1151fe19d_27.matter = .yes ∧
      e.identified check_d4a1151fe19d_27.basis = .yes ∧ e.fits check_d4a1151fe19d_27.matter check_d4a1151fe19d_27.basis = .yes ∧
      condition check_d4a1151fe19d_27.mode e = true ∧ e.performed check_d4a1151fe19d_27.basis check_d4a1151fe19d_27.action = .yes :=
  documented_iff check_d4a1151fe19d_27 e
example : tests check_d4a1151fe19d_27 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第十条（节选）　县级以上人民政府对在乡村振兴促进工作中作出突出贡献或者显著成绩的单位和个人，应当按照国家和自治区有关规定给予表彰和奖励。
转引依据与办理记录
-/
def check_0abd633ae6c7_10 : Rule :=
  ⟨"县级以上人民政府对在乡村振兴促进工作中作出突出贡献或者显著成绩的单位和个人，应当", "国家和自治区有关规定", "给予表彰和奖励", .direct⟩
theorem rule_0abd633ae6c7_10 (e : Evidence) :
    documented check_0abd633ae6c7_10 e = true ↔ e.sameVersion = true ∧ e.inScope check_0abd633ae6c7_10.matter = .yes ∧
      e.identified check_0abd633ae6c7_10.basis = .yes ∧ e.fits check_0abd633ae6c7_10.matter check_0abd633ae6c7_10.basis = .yes ∧
      condition check_0abd633ae6c7_10.mode e = true ∧ e.performed check_0abd633ae6c7_10.basis check_0abd633ae6c7_10.action = .yes :=
  documented_iff check_0abd633ae6c7_10 e
example : tests check_0abd633ae6c7_10 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第三十九条（节选）　因置换土地造成被置换土地利害关系人合法权益损失的，应当按照有关规定给予公平合理补偿。
转引依据与办理记录
-/
def check_0506156c8070_39 : Rule :=
  ⟨"因置换土地造成被置换土地利害关系人合法权益损失的，应当", "有关规定", "给予公平合理补偿", .direct⟩
theorem rule_0506156c8070_39 (e : Evidence) :
    documented check_0506156c8070_39 e = true ↔ e.sameVersion = true ∧ e.inScope check_0506156c8070_39.matter = .yes ∧
      e.identified check_0506156c8070_39.basis = .yes ∧ e.fits check_0506156c8070_39.matter check_0506156c8070_39.basis = .yes ∧
      condition check_0506156c8070_39.mode e = true ∧ e.performed check_0506156c8070_39.basis check_0506156c8070_39.action = .yes :=
  documented_iff check_0506156c8070_39 e
example : tests check_0506156c8070_39 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第六十四条（节选）　未设镇建制的国有农场场部、国有林场场部、垦区的规划建设管理，参照本条例执行。
参照依据与可比性记录
-/
def check_0506156c8070_64 : Rule :=
  ⟨"未设镇建制的国有农场场部、国有林场场部、垦区的规划建设管理，", "本条例", "执行", .reference⟩
theorem rule_0506156c8070_64 (e : Evidence) :
    documented check_0506156c8070_64 e = true ↔ e.sameVersion = true ∧ e.inScope check_0506156c8070_64.matter = .yes ∧
      e.identified check_0506156c8070_64.basis = .yes ∧ e.fits check_0506156c8070_64.matter check_0506156c8070_64.basis = .yes ∧
      condition check_0506156c8070_64.mode e = true ∧ e.performed check_0506156c8070_64.basis check_0506156c8070_64.action = .yes :=
  documented_iff check_0506156c8070_64 e
example : tests check_0506156c8070_64 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《广西壮族自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
原文节选
第八条（节选）　县级以上人民政府和有关部门对在促进就业创业和人才流动等方面取得显著成绩或者作出突出贡献的单位和个人，按照国家和自治区规定给予表彰和奖励。
转引依据与办理记录
-/
def check_9384ca51bc0b_8 : Rule :=
  ⟨"县级以上人民政府和有关部门对在促进就业创业和人才流动等方面取得显著成绩或者作出突出贡献的单位和个人，", "国家和自治区规定", "给予表彰和奖励", .direct⟩
theorem rule_9384ca51bc0b_8 (e : Evidence) :
    documented check_9384ca51bc0b_8 e = true ↔ e.sameVersion = true ∧ e.inScope check_9384ca51bc0b_8.matter = .yes ∧
      e.identified check_9384ca51bc0b_8.basis = .yes ∧ e.fits check_9384ca51bc0b_8.matter check_9384ca51bc0b_8.basis = .yes ∧
      condition check_9384ca51bc0b_8.mode e = true ∧ e.performed check_9384ca51bc0b_8.basis check_9384ca51bc0b_8.action = .yes :=
  documented_iff check_9384ca51bc0b_8 e
example : tests check_9384ca51bc0b_8 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
原文节选
第十一条（节选）　认定为国家级、自治区级人力资源服务产业园的，按照相关规定给予政策支持。
转引依据与办理记录
-/
def check_9384ca51bc0b_11 : Rule :=
  ⟨"认定为国家级、自治区级人力资源服务产业园的，", "相关规定", "给予政策支持", .direct⟩
theorem rule_9384ca51bc0b_11 (e : Evidence) :
    documented check_9384ca51bc0b_11 e = true ↔ e.sameVersion = true ∧ e.inScope check_9384ca51bc0b_11.matter = .yes ∧
      e.identified check_9384ca51bc0b_11.basis = .yes ∧ e.fits check_9384ca51bc0b_11.matter check_9384ca51bc0b_11.basis = .yes ∧
      condition check_9384ca51bc0b_11.mode e = true ∧ e.performed check_9384ca51bc0b_11.basis check_9384ca51bc0b_11.action = .yes :=
  documented_iff check_9384ca51bc0b_11 e
example : tests check_9384ca51bc0b_11 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582
原文节选
第五十一条（节选）　设区的市、县级和乡、民族乡、镇人民代表大会代表建议、批评和意见工作，可以参照本条例执行。
参照依据与可比性记录
-/
def check_0dc394c97bb9_51 : Rule :=
  ⟨"设区的市、县级和乡、民族乡、镇人民代表大会代表建议、批评和意见工作，可以", "本条例", "执行", .reference⟩
theorem rule_0dc394c97bb9_51 (e : Evidence) :
    documented check_0dc394c97bb9_51 e = true ↔ e.sameVersion = true ∧ e.inScope check_0dc394c97bb9_51.matter = .yes ∧
      e.identified check_0dc394c97bb9_51.basis = .yes ∧ e.fits check_0dc394c97bb9_51.matter check_0dc394c97bb9_51.basis = .yes ∧
      condition check_0dc394c97bb9_51.mode e = true ∧ e.performed check_0dc394c97bb9_51.basis check_0dc394c97bb9_51.action = .yes :=
  documented_iff check_0dc394c97bb9_51 e
example : tests check_0dc394c97bb9_51 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《广西壮族自治区人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec60e8d5b0d
原文节选
第十八条（节选）　设区的市级、县级、乡级人民代表大会代表的视察活动，可以参照本办法执行。
参照依据与可比性记录
-/
def check_617d30719cef_18 : Rule :=
  ⟨"设区的市级、县级、乡级人民代表大会代表的视察活动，可以", "本办法", "执行", .reference⟩
theorem rule_617d30719cef_18 (e : Evidence) :
    documented check_617d30719cef_18 e = true ↔ e.sameVersion = true ∧ e.inScope check_617d30719cef_18.matter = .yes ∧
      e.identified check_617d30719cef_18.basis = .yes ∧ e.fits check_617d30719cef_18.matter check_617d30719cef_18.basis = .yes ∧
      condition check_617d30719cef_18.mode e = true ∧ e.performed check_617d30719cef_18.basis check_617d30719cef_18.action = .yes :=
  documented_iff check_617d30719cef_18 e
example : tests check_617d30719cef_18 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《广西壮族自治区人民代表大会代表议案工作规则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b17f33b2
原文节选
第二十九条（节选）　设区的市、县级人民代表大会代表议案工作，可以参照本规则执行。
参照依据与可比性记录
-/
def check_e269e9779c04_29 : Rule :=
  ⟨"设区的市、县级人民代表大会代表议案工作，可以", "本规则", "执行", .reference⟩
theorem rule_e269e9779c04_29 (e : Evidence) :
    documented check_e269e9779c04_29 e = true ↔ e.sameVersion = true ∧ e.inScope check_e269e9779c04_29.matter = .yes ∧
      e.identified check_e269e9779c04_29.basis = .yes ∧ e.fits check_e269e9779c04_29.matter check_e269e9779c04_29.basis = .yes ∧
      condition check_e269e9779c04_29.mode e = true ∧ e.performed check_e269e9779c04_29.basis check_e269e9779c04_29.action = .yes :=
  documented_iff check_e269e9779c04_29 e
example : tests check_e269e9779c04_29 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181841e13a001842c20c817150c
原文节选
第二十三条（节选）　常委会任命的国家机关工作人员，依照《广西壮族自治区实施宪法宣誓制度办法》的有关规定进行宪法宣誓。
转引依据与办理记录
-/
def check_5b669e38535e_23 : Rule :=
  ⟨"常委会任命的国家机关工作人员，", "《广西壮族自治区实施宪法宣誓制度办法》的有关规定", "进行宪法宣誓", .direct⟩
theorem rule_5b669e38535e_23 (e : Evidence) :
    documented check_5b669e38535e_23 e = true ↔ e.sameVersion = true ∧ e.inScope check_5b669e38535e_23.matter = .yes ∧
      e.identified check_5b669e38535e_23.basis = .yes ∧ e.fits check_5b669e38535e_23.matter check_5b669e38535e_23.basis = .yes ∧
      condition check_5b669e38535e_23.mode e = true ∧ e.performed check_5b669e38535e_23.basis check_5b669e38535e_23.action = .yes :=
  documented_iff check_5b669e38535e_23 e
example : tests check_5b669e38535e_23 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181841e13a001842c20c817150c
原文节选
第二十五条（节选）　本自治区设区的市、县（自治县、市、区）人大常委会的人事任免工作可以参照本办法执行。
参照依据与可比性记录
-/
def check_5b669e38535e_25 : Rule :=
  ⟨"本自治区设区的市、县（自治县、市、区）人大常委会的人事任免工作可以", "本办法", "执行", .reference⟩
theorem rule_5b669e38535e_25 (e : Evidence) :
    documented check_5b669e38535e_25 e = true ↔ e.sameVersion = true ∧ e.inScope check_5b669e38535e_25.matter = .yes ∧
      e.identified check_5b669e38535e_25.basis = .yes ∧ e.fits check_5b669e38535e_25.matter check_5b669e38535e_25.basis = .yes ∧
      condition check_5b669e38535e_25.mode e = true ∧ e.performed check_5b669e38535e_25.basis check_5b669e38535e_25.action = .yes :=
  documented_iff check_5b669e38535e_25 e
example : tests check_5b669e38535e_25 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014
原文节选
第三条（节选）　常委会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，依照宪法和法律法规规定行使职权。
转引依据与办理记录
-/
def check_20a0ab9dc7a3_3 : Rule :=
  ⟨"常委会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，", "宪法和法律法规规定", "行使职权", .direct⟩
theorem rule_20a0ab9dc7a3_3 (e : Evidence) :
    documented check_20a0ab9dc7a3_3 e = true ↔ e.sameVersion = true ∧ e.inScope check_20a0ab9dc7a3_3.matter = .yes ∧
      e.identified check_20a0ab9dc7a3_3.basis = .yes ∧ e.fits check_20a0ab9dc7a3_3.matter check_20a0ab9dc7a3_3.basis = .yes ∧
      condition check_20a0ab9dc7a3_3.mode e = true ∧ e.performed check_20a0ab9dc7a3_3.basis check_20a0ab9dc7a3_3.action = .yes :=
  documented_iff check_20a0ab9dc7a3_3 e
example : tests check_20a0ab9dc7a3_3 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第五十六条（节选）　企业分支机构经企业授权同意，与分支机构的职工方就劳动报酬事项进行工资集体协商和签订、履行工资集体合同，依照本条例执行。
转引依据与办理记录
-/
def check_666f3d3ea3ae_56 : Rule :=
  ⟨"企业分支机构经企业授权同意，与分支机构的职工方就劳动报酬事项进行工资集体协商和签订、履行工资集体合同，", "本条例", "执行", .direct⟩
theorem rule_666f3d3ea3ae_56 (e : Evidence) :
    documented check_666f3d3ea3ae_56 e = true ↔ e.sameVersion = true ∧ e.inScope check_666f3d3ea3ae_56.matter = .yes ∧
      e.identified check_666f3d3ea3ae_56.basis = .yes ∧ e.fits check_666f3d3ea3ae_56.matter check_666f3d3ea3ae_56.basis = .yes ∧
      condition check_666f3d3ea3ae_56.mode e = true ∧ e.performed check_666f3d3ea3ae_56.basis check_666f3d3ea3ae_56.action = .yes :=
  documented_iff check_666f3d3ea3ae_56 e
example : tests check_666f3d3ea3ae_56 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第五十七条（节选）　实行企业化管理的事业单位、民办非企业单位和个体经济组织开展工资集体协商，参照本条例执行。
参照依据与可比性记录
-/
def check_666f3d3ea3ae_57 : Rule :=
  ⟨"实行企业化管理的事业单位、民办非企业单位和个体经济组织开展工资集体协商，", "本条例", "执行", .reference⟩
theorem rule_666f3d3ea3ae_57 (e : Evidence) :
    documented check_666f3d3ea3ae_57 e = true ↔ e.sameVersion = true ∧ e.inScope check_666f3d3ea3ae_57.matter = .yes ∧
      e.identified check_666f3d3ea3ae_57.basis = .yes ∧ e.fits check_666f3d3ea3ae_57.matter check_666f3d3ea3ae_57.basis = .yes ∧
      condition check_666f3d3ea3ae_57.mode e = true ∧ e.performed check_666f3d3ea3ae_57.basis check_666f3d3ea3ae_57.action = .yes :=
  documented_iff check_666f3d3ea3ae_57 e
example : tests check_666f3d3ea3ae_57 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《广西壮族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
原文节选
第五十四条（节选）　本自治区行政区域内实行企业化管理的事业单位和民办非企业单位的民主管理，参照本条例执行。
参照依据与可比性记录
-/
def check_b25e711425e5_54 : Rule :=
  ⟨"本自治区行政区域内实行企业化管理的事业单位和民办非企业单位的民主管理，", "本条例", "执行", .reference⟩
theorem rule_b25e711425e5_54 (e : Evidence) :
    documented check_b25e711425e5_54 e = true ↔ e.sameVersion = true ∧ e.inScope check_b25e711425e5_54.matter = .yes ∧
      e.identified check_b25e711425e5_54.basis = .yes ∧ e.fits check_b25e711425e5_54.matter check_b25e711425e5_54.basis = .yes ∧
      condition check_b25e711425e5_54.mode e = true ∧ e.performed check_b25e711425e5_54.basis check_b25e711425e5_54.action = .yes :=
  documented_iff check_b25e711425e5_54 e
example : tests check_b25e711425e5_54 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《广西壮族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
原文节选
第五十六条（节选）　企业民主管理中的平等协商和集体合同的签订、管理等，按照国家和自治区的有关规定执行。
转引依据与办理记录
-/
def check_b25e711425e5_56 : Rule :=
  ⟨"企业民主管理中的平等协商和集体合同的签订、管理等，", "国家和自治区的有关规定", "执行", .direct⟩
theorem rule_b25e711425e5_56 (e : Evidence) :
    documented check_b25e711425e5_56 e = true ↔ e.sameVersion = true ∧ e.inScope check_b25e711425e5_56.matter = .yes ∧
      e.identified check_b25e711425e5_56.basis = .yes ∧ e.fits check_b25e711425e5_56.matter check_b25e711425e5_56.basis = .yes ∧
      condition check_b25e711425e5_56.mode e = true ∧ e.performed check_b25e711425e5_56.basis check_b25e711425e5_56.action = .yes :=
  documented_iff check_b25e711425e5_56 e
example : tests check_b25e711425e5_56 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a1777a4d00f7f
原文节选
第八条（节选）　符合国家产业政策的水泥生产项目需要扩建或者改建的，应当按照散装水泥发放能力不低于总生产能力百分之七十的标准进行设计和同步建设。
转引依据与办理记录
-/
def check_bb61ac1fccbc_8 : Rule :=
  ⟨"符合国家产业政策的水泥生产项目需要扩建或者改建的，应当", "散装水泥发放能力不低于总生产能力百分之七十的标准", "进行设计和同步建设", .direct⟩
theorem rule_bb61ac1fccbc_8 (e : Evidence) :
    documented check_bb61ac1fccbc_8 e = true ↔ e.sameVersion = true ∧ e.inScope check_bb61ac1fccbc_8.matter = .yes ∧
      e.identified check_bb61ac1fccbc_8.basis = .yes ∧ e.fits check_bb61ac1fccbc_8.matter check_bb61ac1fccbc_8.basis = .yes ∧
      condition check_bb61ac1fccbc_8.mode e = true ∧ e.performed check_bb61ac1fccbc_8.basis check_bb61ac1fccbc_8.action = .yes :=
  documented_iff check_bb61ac1fccbc_8 e
example : tests check_bb61ac1fccbc_8 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第十一条（节选）　县级以上人民政府及其有关部门按照国家和自治区的有关规定，对在养老服务中做出突出贡献的单位和个人给予表彰或者奖励。
转引依据与办理记录
-/
def check_9d2660b36a4d_11 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "国家和自治区的有关规定", "对在养老服务中做出突出贡献的单位和个人给予表彰或者奖励", .direct⟩
theorem rule_9d2660b36a4d_11 (e : Evidence) :
    documented check_9d2660b36a4d_11 e = true ↔ e.sameVersion = true ∧ e.inScope check_9d2660b36a4d_11.matter = .yes ∧
      e.identified check_9d2660b36a4d_11.basis = .yes ∧ e.fits check_9d2660b36a4d_11.matter check_9d2660b36a4d_11.basis = .yes ∧
      condition check_9d2660b36a4d_11.mode e = true ∧ e.performed check_9d2660b36a4d_11.basis check_9d2660b36a4d_11.action = .yes :=
  documented_iff check_9d2660b36a4d_11 e
example : tests check_9d2660b36a4d_11 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第五十一条（节选）　养老服务机构符合条件的，按照国家和自治区有关规定享受税费优惠政策和建设、运营补贴。
转引依据与办理记录
-/
def check_9d2660b36a4d_51 : Rule :=
  ⟨"养老服务机构符合条件的，", "国家和自治区有关规定", "享受税费优惠政策和建设、运营补贴", .direct⟩
theorem rule_9d2660b36a4d_51 (e : Evidence) :
    documented check_9d2660b36a4d_51 e = true ↔ e.sameVersion = true ∧ e.inScope check_9d2660b36a4d_51.matter = .yes ∧
      e.identified check_9d2660b36a4d_51.basis = .yes ∧ e.fits check_9d2660b36a4d_51.matter check_9d2660b36a4d_51.basis = .yes ∧
      condition check_9d2660b36a4d_51.mode e = true ∧ e.performed check_9d2660b36a4d_51.basis check_9d2660b36a4d_51.action = .yes :=
  documented_iff check_9d2660b36a4d_51 e
example : tests check_9d2660b36a4d_51 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674b2ab4
原文节选
第十九条（节选）　从事农业机械维修、作业服务，国家和自治区没有制定标准或者技术规范的，按照经营者和使用者双方约定的标准执行。
转引依据与办理记录
-/
def check_b059cde410f3_19 : Rule :=
  ⟨"从事农业机械维修、作业服务，国家和自治区没有制定标准或者技术规范的，", "经营者和使用者双方约定的标准", "执行", .direct⟩
theorem rule_b059cde410f3_19 (e : Evidence) :
    documented check_b059cde410f3_19 e = true ↔ e.sameVersion = true ∧ e.inScope check_b059cde410f3_19.matter = .yes ∧
      e.identified check_b059cde410f3_19.basis = .yes ∧ e.fits check_b059cde410f3_19.matter check_b059cde410f3_19.basis = .yes ∧
      condition check_b059cde410f3_19.mode e = true ∧ e.performed check_b059cde410f3_19.basis check_b059cde410f3_19.action = .yes :=
  documented_iff check_b059cde410f3_19 e
example : tests check_b059cde410f3_19 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674e2ab5
原文节选
第八条（节选）　登记的各项具体工作，依照国家、自治区的有关规定执行。
转引依据与办理记录
-/
def check_db16ac8789e5_8 : Rule :=
  ⟨"登记的各项具体工作，", "国家、自治区的有关规定", "执行", .direct⟩
theorem rule_db16ac8789e5_8 (e : Evidence) :
    documented check_db16ac8789e5_8 e = true ↔ e.sameVersion = true ∧ e.inScope check_db16ac8789e5_8.matter = .yes ∧
      e.identified check_db16ac8789e5_8.basis = .yes ∧ e.fits check_db16ac8789e5_8.matter check_db16ac8789e5_8.basis = .yes ∧
      condition check_db16ac8789e5_8.mode e = true ∧ e.performed check_db16ac8789e5_8.basis check_db16ac8789e5_8.action = .yes :=
  documented_iff check_db16ac8789e5_8 e
example : tests check_db16ac8789e5_8 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca94d7aa02d3
原文节选
第三十三条（节选）　用水户应当按照供水用水双方约定支付水费。
转引依据与办理记录
-/
def check_a762b80d8c52_33 : Rule :=
  ⟨"用水户应当", "供水用水双方约定", "支付水费", .direct⟩
theorem rule_a762b80d8c52_33 (e : Evidence) :
    documented check_a762b80d8c52_33 e = true ↔ e.sameVersion = true ∧ e.inScope check_a762b80d8c52_33.matter = .yes ∧
      e.identified check_a762b80d8c52_33.basis = .yes ∧ e.fits check_a762b80d8c52_33.matter check_a762b80d8c52_33.basis = .yes ∧
      condition check_a762b80d8c52_33.mode e = true ∧ e.performed check_a762b80d8c52_33.basis check_a762b80d8c52_33.action = .yes :=
  documented_iff check_a762b80d8c52_33 e
example : tests check_a762b80d8c52_33 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第二十一条（节选）　农村公路建设项目应当按照国家有关规定设定保修期限，具体期限由项目业主和施工单位在合同中约定。
转引依据与办理记录
-/
def check_b794883fe0ab_21 : Rule :=
  ⟨"农村公路建设项目应当", "国家有关规定设定保修期限", "具体期限由项目业主和施工单位在合同中约定", .direct⟩
theorem rule_b794883fe0ab_21 (e : Evidence) :
    documented check_b794883fe0ab_21 e = true ↔ e.sameVersion = true ∧ e.inScope check_b794883fe0ab_21.matter = .yes ∧
      e.identified check_b794883fe0ab_21.basis = .yes ∧ e.fits check_b794883fe0ab_21.matter check_b794883fe0ab_21.basis = .yes ∧
      condition check_b794883fe0ab_21.mode e = true ∧ e.performed check_b794883fe0ab_21.basis check_b794883fe0ab_21.action = .yes :=
  documented_iff check_b794883fe0ab_21 e
example : tests check_b794883fe0ab_21 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844ec140452
原文节选
第十九条（节选）　从事农村能源工程设计、施工的单位应当按照国家有关规定，取得相应资质证书，接受县级以上农村能源主管部门的监督管理。
转引依据与办理记录
-/
def check_81c1f7a66fad_19 : Rule :=
  ⟨"从事农村能源工程设计、施工的单位应当", "国家有关规定", "取得相应资质证书，接受县级以上农村能源主管部门的监督管理", .direct⟩
theorem rule_81c1f7a66fad_19 (e : Evidence) :
    documented check_81c1f7a66fad_19 e = true ↔ e.sameVersion = true ∧ e.inScope check_81c1f7a66fad_19.matter = .yes ∧
      e.identified check_81c1f7a66fad_19.basis = .yes ∧ e.fits check_81c1f7a66fad_19.matter check_81c1f7a66fad_19.basis = .yes ∧
      condition check_81c1f7a66fad_19.mode e = true ∧ e.performed check_81c1f7a66fad_19.basis check_81c1f7a66fad_19.action = .yes :=
  documented_iff check_81c1f7a66fad_19 e
example : tests check_81c1f7a66fad_19 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844ec140452
原文节选
第二十一条（节选）　从事农村能源开发利用及农村用能的单位，应当按照农村能源主管部门的要求，及时如实提供有关统计资料和数据。
转引依据与办理记录
-/
def check_81c1f7a66fad_21 : Rule :=
  ⟨"从事农村能源开发利用及农村用能的单位，应当", "农村能源主管部门的要求", "及时如实提供有关统计资料和数据", .direct⟩
theorem rule_81c1f7a66fad_21 (e : Evidence) :
    documented check_81c1f7a66fad_21 e = true ↔ e.sameVersion = true ∧ e.inScope check_81c1f7a66fad_21.matter = .yes ∧
      e.identified check_81c1f7a66fad_21.basis = .yes ∧ e.fits check_81c1f7a66fad_21.matter check_81c1f7a66fad_21.basis = .yes ∧
      condition check_81c1f7a66fad_21.mode e = true ∧ e.performed check_81c1f7a66fad_21.basis check_81c1f7a66fad_21.action = .yes :=
  documented_iff check_81c1f7a66fad_21 e
example : tests check_81c1f7a66fad_21 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b4f580a28
原文节选
第十六条（节选）　对于土地的承包，发包方应当按照《中华人民共和国土地管理法》的规定发包，从签订合同之日起，承包经营期限为三十年。
转引依据与办理记录
-/
def check_3b4bc875ad85_16 : Rule :=
  ⟨"对于土地的承包，发包方应当", "《中华人民共和国土地管理法》的规定", "发包，从签订合同之日起，承包经营期限为三十年", .direct⟩
theorem rule_3b4bc875ad85_16 (e : Evidence) :
    documented check_3b4bc875ad85_16 e = true ↔ e.sameVersion = true ∧ e.inScope check_3b4bc875ad85_16.matter = .yes ∧
      e.identified check_3b4bc875ad85_16.basis = .yes ∧ e.fits check_3b4bc875ad85_16.matter check_3b4bc875ad85_16.basis = .yes ∧
      condition check_3b4bc875ad85_16.mode e = true ∧ e.performed check_3b4bc875ad85_16.basis check_3b4bc875ad85_16.action = .yes :=
  documented_iff check_3b4bc875ad85_16 e
example : tests check_3b4bc875ad85_16 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b4f580a28
原文节选
第三十一条（节选）　国有农业企业和其他农业企业管辖的农村集体经济组织的承包合同，参照本条例执行。
参照依据与可比性记录
-/
def check_3b4bc875ad85_31 : Rule :=
  ⟨"国有农业企业和其他农业企业管辖的农村集体经济组织的承包合同，", "本条例", "执行", .reference⟩
theorem rule_3b4bc875ad85_31 (e : Evidence) :
    documented check_3b4bc875ad85_31 e = true ↔ e.sameVersion = true ∧ e.inScope check_3b4bc875ad85_31.matter = .yes ∧
      e.identified check_3b4bc875ad85_31.basis = .yes ∧ e.fits check_3b4bc875ad85_31.matter check_3b4bc875ad85_31.basis = .yes ∧
      condition check_3b4bc875ad85_31.mode e = true ∧ e.performed check_3b4bc875ad85_31.basis check_3b4bc875ad85_31.action = .yes :=
  documented_iff check_3b4bc875ad85_31 e
example : tests check_3b4bc875ad85_31 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《广西壮族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b4f580a28
原文节选
第三十二条（节选）　本条例公布之前签订的农村集体经济承包合同继续有效，按照本条例的规定进行管理。
转引依据与办理记录
-/
def check_3b4bc875ad85_32 : Rule :=
  ⟨"本条例公布之前签订的农村集体经济承包合同继续有效，", "本条例的规定", "进行管理", .direct⟩
theorem rule_3b4bc875ad85_32 (e : Evidence) :
    documented check_3b4bc875ad85_32 e = true ↔ e.sameVersion = true ∧ e.inScope check_3b4bc875ad85_32.matter = .yes ∧
      e.identified check_3b4bc875ad85_32.basis = .yes ∧ e.fits check_3b4bc875ad85_32.matter check_3b4bc875ad85_32.basis = .yes ∧
      condition check_3b4bc875ad85_32.mode e = true ∧ e.performed check_3b4bc875ad85_32.basis check_3b4bc875ad85_32.action = .yes :=
  documented_iff check_3b4bc875ad85_32 e
example : tests check_3b4bc875ad85_32 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d479d0c0b
原文节选
第七条（节选）　集体资产属于该农村集体经济组织内的全体成员集体所有，由该集体经济组织成员依照法律的规定行使集体资产所有权。
转引依据与办理记录
-/
def check_7fdd8cbc6f7a_7 : Rule :=
  ⟨"集体资产属于该农村集体经济组织内的全体成员集体所有，由该集体经济组织成员", "法律的规定", "行使集体资产所有权", .direct⟩
theorem rule_7fdd8cbc6f7a_7 (e : Evidence) :
    documented check_7fdd8cbc6f7a_7 e = true ↔ e.sameVersion = true ∧ e.inScope check_7fdd8cbc6f7a_7.matter = .yes ∧
      e.identified check_7fdd8cbc6f7a_7.basis = .yes ∧ e.fits check_7fdd8cbc6f7a_7.matter check_7fdd8cbc6f7a_7.basis = .yes ∧
      condition check_7fdd8cbc6f7a_7.mode e = true ∧ e.performed check_7fdd8cbc6f7a_7.basis check_7fdd8cbc6f7a_7.action = .yes :=
  documented_iff check_7fdd8cbc6f7a_7 e
example : tests check_7fdd8cbc6f7a_7 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d479d0c0b
原文节选
第二十四条（节选）　农村集体经济组织必须建立健全现金管理和开支审批制度，财会人员应当及时准确地核算收入、支出和结存，按照国家规定编制财务会计报表，年终编制年度财务收支决算，并报送农村经济经营管理机构。
转引依据与办理记录
-/
def check_7fdd8cbc6f7a_24 : Rule :=
  ⟨"农村集体经济组织必须建立健全现金管理和开支审批制度，财会人员应当及时准确地核算收入、支出和结存，", "国家规定", "编制财务会计报表，年终编制年度财务收支决算，并报送农村经济经营管理机构", .direct⟩
theorem rule_7fdd8cbc6f7a_24 (e : Evidence) :
    documented check_7fdd8cbc6f7a_24 e = true ↔ e.sameVersion = true ∧ e.inScope check_7fdd8cbc6f7a_24.matter = .yes ∧
      e.identified check_7fdd8cbc6f7a_24.basis = .yes ∧ e.fits check_7fdd8cbc6f7a_24.matter check_7fdd8cbc6f7a_24.basis = .yes ∧
      condition check_7fdd8cbc6f7a_24.mode e = true ∧ e.performed check_7fdd8cbc6f7a_24.basis check_7fdd8cbc6f7a_24.action = .yes :=
  documented_iff check_7fdd8cbc6f7a_24 e
example : tests check_7fdd8cbc6f7a_24 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第二条（节选）　对劳动人事争议范围的界定依照国家劳动人事争议有关法律、法规的规定执行。
转引依据与办理记录
-/
def check_ee0877faad2f_2 : Rule :=
  ⟨"对劳动人事争议范围的界定", "国家劳动人事争议有关法律、法规的规定", "执行", .direct⟩
theorem rule_ee0877faad2f_2 (e : Evidence) :
    documented check_ee0877faad2f_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_ee0877faad2f_2.matter = .yes ∧
      e.identified check_ee0877faad2f_2.basis = .yes ∧ e.fits check_ee0877faad2f_2.matter check_ee0877faad2f_2.basis = .yes ∧
      condition check_ee0877faad2f_2.mode e = true ∧ e.performed check_ee0877faad2f_2.basis check_ee0877faad2f_2.action = .yes :=
  documented_iff check_ee0877faad2f_2 e
example : tests check_ee0877faad2f_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第五十一条（节选）　劳动能力鉴定以及职业病的鉴定费用承担按照国家和自治区有关规定处理。
转引依据与办理记录
-/
def check_ee0877faad2f_51 : Rule :=
  ⟨"劳动能力鉴定以及职业病的鉴定费用承担", "国家和自治区有关规定", "处理", .direct⟩
theorem rule_ee0877faad2f_51 (e : Evidence) :
    documented check_ee0877faad2f_51 e = true ↔ e.sameVersion = true ∧ e.inScope check_ee0877faad2f_51.matter = .yes ∧
      e.identified check_ee0877faad2f_51.basis = .yes ∧ e.fits check_ee0877faad2f_51.matter check_ee0877faad2f_51.basis = .yes ∧
      condition check_ee0877faad2f_51.mode e = true ∧ e.performed check_ee0877faad2f_51.basis check_ee0877faad2f_51.action = .yes :=
  documented_iff check_ee0877faad2f_51 e
example : tests check_ee0877faad2f_51 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区北海银滩保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de033a1cc7
原文节选
第十三条（节选）　确需对北海银滩规划内容进行修改的，应当按照原审批程序办理。
转引依据与办理记录
-/
def check_a758dd9a3a8e_13 : Rule :=
  ⟨"确需对北海银滩规划内容进行修改的，应当", "原审批程序", "办理", .direct⟩
theorem rule_a758dd9a3a8e_13 (e : Evidence) :
    documented check_a758dd9a3a8e_13 e = true ↔ e.sameVersion = true ∧ e.inScope check_a758dd9a3a8e_13.matter = .yes ∧
      e.identified check_a758dd9a3a8e_13.basis = .yes ∧ e.fits check_a758dd9a3a8e_13.matter check_a758dd9a3a8e_13.basis = .yes ∧
      condition check_a758dd9a3a8e_13.mode e = true ∧ e.performed check_a758dd9a3a8e_13.basis check_a758dd9a3a8e_13.action = .yes :=
  documented_iff check_a758dd9a3a8e_13 e
example : tests check_a758dd9a3a8e_13 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f9ba16f2
原文节选
第十六条（节选）　变更登记手续应当依照本条例规定的程序办理。
转引依据与办理记录
-/
def check_31a6894971ec_16 : Rule :=
  ⟨"变更登记手续应当", "本条例规定的程序", "办理", .direct⟩
theorem rule_31a6894971ec_16 (e : Evidence) :
    documented check_31a6894971ec_16 e = true ↔ e.sameVersion = true ∧ e.inScope check_31a6894971ec_16.matter = .yes ∧
      e.identified check_31a6894971ec_16.basis = .yes ∧ e.fits check_31a6894971ec_16.matter check_31a6894971ec_16.basis = .yes ∧
      condition check_31a6894971ec_16.mode e = true ∧ e.performed check_31a6894971ec_16.basis check_31a6894971ec_16.action = .yes :=
  documented_iff check_31a6894971ec_16 e
example : tests check_31a6894971ec_16 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f9ba16f2
原文节选
第三十条（节选）　司法鉴定实施程序和适用的标准、技术规范，按照国家有关规定执行，并在司法鉴定文书上注明。
转引依据与办理记录
-/
def check_31a6894971ec_30 : Rule :=
  ⟨"司法鉴定实施程序和适用的标准、技术规范，", "国家有关规定", "执行，并在司法鉴定文书上注明", .direct⟩
theorem rule_31a6894971ec_30 (e : Evidence) :
    documented check_31a6894971ec_30 e = true ↔ e.sameVersion = true ∧ e.inScope check_31a6894971ec_30.matter = .yes ∧
      e.identified check_31a6894971ec_30.basis = .yes ∧ e.fits check_31a6894971ec_30.matter check_31a6894971ec_30.basis = .yes ∧
      condition check_31a6894971ec_30.mode e = true ∧ e.performed check_31a6894971ec_30.basis check_31a6894971ec_30.action = .yes :=
  documented_iff check_31a6894971ec_30 e
example : tests check_31a6894971ec_30 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f9ba16f2
原文节选
第四十九条（节选）　司法鉴定机构为调解、仲裁、行政复议、公证、保险服务等提供鉴定的，参照本条例执行。
参照依据与可比性记录
-/
def check_31a6894971ec_49 : Rule :=
  ⟨"司法鉴定机构为调解、仲裁、行政复议、公证、保险服务等提供鉴定的，", "本条例", "执行", .reference⟩
theorem rule_31a6894971ec_49 (e : Evidence) :
    documented check_31a6894971ec_49 e = true ↔ e.sameVersion = true ∧ e.inScope check_31a6894971ec_49.matter = .yes ∧
      e.identified check_31a6894971ec_49.basis = .yes ∧ e.fits check_31a6894971ec_49.matter check_31a6894971ec_49.basis = .yes ∧
      condition check_31a6894971ec_49.mode e = true ∧ e.performed check_31a6894971ec_49.basis check_31a6894971ec_49.action = .yes :=
  documented_iff check_31a6894971ec_49 e
example : tests check_31a6894971ec_49 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ec3030d5dc3
原文节选
第十五条（节选）　进行检查时，应当邀请上一级人民代表大会代表参加，检查的程序参照本条例执行，检查情况书面报送委托的人大常委会。
参照依据与可比性记录
-/
def check_8472b5f24357_15 : Rule :=
  ⟨"进行检查时，应当邀请上一级人民代表大会代表参加，检查的程序", "本条例", "执行，检查情况书面报送委托的人大常委会", .reference⟩
theorem rule_8472b5f24357_15 (e : Evidence) :
    documented check_8472b5f24357_15 e = true ↔ e.sameVersion = true ∧ e.inScope check_8472b5f24357_15.matter = .yes ∧
      e.identified check_8472b5f24357_15.basis = .yes ∧ e.fits check_8472b5f24357_15.matter check_8472b5f24357_15.basis = .yes ∧
      condition check_8472b5f24357_15.mode e = true ∧ e.performed check_8472b5f24357_15.basis check_8472b5f24357_15.action = .yes :=
  documented_iff check_8472b5f24357_15 e
example : tests check_8472b5f24357_15 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ec3030d5dc3
原文节选
第二十一条（节选）　对自治条例、单行条例在其行政区域内的实施情况进行检查，可以参照本条例执行。
参照依据与可比性记录
-/
def check_8472b5f24357_21 : Rule :=
  ⟨"对自治条例、单行条例在其行政区域内的实施情况进行检查，可以", "本条例", "执行", .reference⟩
theorem rule_8472b5f24357_21 (e : Evidence) :
    documented check_8472b5f24357_21 e = true ↔ e.sameVersion = true ∧ e.inScope check_8472b5f24357_21.matter = .yes ∧
      e.identified check_8472b5f24357_21.basis = .yes ∧ e.fits check_8472b5f24357_21.matter check_8472b5f24357_21.basis = .yes ∧
      condition check_8472b5f24357_21.mode e = true ∧ e.performed check_8472b5f24357_21.basis check_8472b5f24357_21.action = .yes :=
  documented_iff check_8472b5f24357_21 e
example : tests check_8472b5f24357_21 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18
原文节选
第十六条（节选）　县级以上人民代表大会常务委员会按照有备必审的要求完善审查工作机制，细化审查内容，规范审查程序，综合运用主动审查、依申请审查、移送审查、专项审查和联合审查等方式，依法对规范性文件开展审查。
转引依据与办理记录
-/
def check_e2d3e0481cbb_16 : Rule :=
  ⟨"县级以上人民代表大会常务委员会", "有备必审的要求", "完善审查工作机制，细化审查内容，规范审查程序，综合运用主动审查、依申请审查、移送审查、专项审查和联合审查等方式，依法对规范性文件开展审查", .direct⟩
theorem rule_e2d3e0481cbb_16 (e : Evidence) :
    documented check_e2d3e0481cbb_16 e = true ↔ e.sameVersion = true ∧ e.inScope check_e2d3e0481cbb_16.matter = .yes ∧
      e.identified check_e2d3e0481cbb_16.basis = .yes ∧ e.fits check_e2d3e0481cbb_16.matter check_e2d3e0481cbb_16.basis = .yes ∧
      condition check_e2d3e0481cbb_16.mode e = true ∧ e.performed check_e2d3e0481cbb_16.basis check_e2d3e0481cbb_16.action = .yes :=
  documented_iff check_e2d3e0481cbb_16 e
example : tests check_e2d3e0481cbb_16 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7f3385b1b
原文节选
第十四条（节选）　人民代表大会常务委员会讨论、决定重大事项，依照有关法律法规和本级人民代表大会常务委员会议事规则的规定进行。
转引依据与办理记录
-/
def check_d16c39584e59_14 : Rule :=
  ⟨"人民代表大会常务委员会讨论、决定重大事项，", "有关法律法规和本级人民代表大会常务委员会议事规则的规定", "进行", .direct⟩
theorem rule_d16c39584e59_14 (e : Evidence) :
    documented check_d16c39584e59_14 e = true ↔ e.sameVersion = true ∧ e.inScope check_d16c39584e59_14.matter = .yes ∧
      e.identified check_d16c39584e59_14.basis = .yes ∧ e.fits check_d16c39584e59_14.matter check_d16c39584e59_14.basis = .yes ∧
      condition check_d16c39584e59_14.mode e = true ∧ e.performed check_d16c39584e59_14.basis check_d16c39584e59_14.action = .yes :=
  documented_iff check_d16c39584e59_14 e
example : tests check_d16c39584e59_14 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第十二条（节选）　各级人民代表大会代表名额，依照《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》的规定分别确定。
转引依据与办理记录
-/
def check_d618a471594d_12 : Rule :=
  ⟨"各级人民代表大会代表名额，", "《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》的规定", "分别确定", .direct⟩
theorem rule_d618a471594d_12 (e : Evidence) :
    documented check_d618a471594d_12 e = true ↔ e.sameVersion = true ∧ e.inScope check_d618a471594d_12.matter = .yes ∧
      e.identified check_d618a471594d_12.basis = .yes ∧ e.fits check_d618a471594d_12.matter check_d618a471594d_12.basis = .yes ∧
      condition check_d618a471594d_12.mode e = true ∧ e.performed check_d618a471594d_12.basis check_d618a471594d_12.action = .yes :=
  documented_iff check_d618a471594d_12 e
example : tests check_d618a471594d_12 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第五十一条（节选）　罢免要求、罢免案的提出和罢免程序依照《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》的有关规定办理。
转引依据与办理记录
-/
def check_d618a471594d_51 : Rule :=
  ⟨"罢免要求、罢免案的提出和罢免程序", "《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》的有关规定", "办理", .direct⟩
theorem rule_d618a471594d_51 (e : Evidence) :
    documented check_d618a471594d_51 e = true ↔ e.sameVersion = true ∧ e.inScope check_d618a471594d_51.matter = .yes ∧
      e.identified check_d618a471594d_51.basis = .yes ∧ e.fits check_d618a471594d_51.matter check_d618a471594d_51.basis = .yes ∧
      condition check_d618a471594d_51.mode e = true ∧ e.performed check_d618a471594d_51.basis check_d618a471594d_51.action = .yes :=
  documented_iff check_d618a471594d_51 e
example : tests check_d618a471594d_51 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第十三条（节选）　经鉴别确定固体废物属性后，应当按照有关规定实施分类管理。
转引依据与办理记录
-/
def check_1bb91f5e4999_13 : Rule :=
  ⟨"经鉴别确定固体废物属性后，应当", "有关规定", "实施分类管理", .direct⟩
theorem rule_1bb91f5e4999_13 (e : Evidence) :
    documented check_1bb91f5e4999_13 e = true ↔ e.sameVersion = true ∧ e.inScope check_1bb91f5e4999_13.matter = .yes ∧
      e.identified check_1bb91f5e4999_13.basis = .yes ∧ e.fits check_1bb91f5e4999_13.matter check_1bb91f5e4999_13.basis = .yes ∧
      condition check_1bb91f5e4999_13.mode e = true ∧ e.performed check_1bb91f5e4999_13.basis check_1bb91f5e4999_13.action = .yes :=
  documented_iff check_1bb91f5e4999_13 e
example : tests check_1bb91f5e4999_13 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第二十一条（节选）　对病死或者死因不明的禽畜尸体应当按照法律、法规的相关规定进行无害化处置。
转引依据与办理记录
-/
def check_1bb91f5e4999_21 : Rule :=
  ⟨"对病死或者死因不明的禽畜尸体应当", "法律、法规的相关规定", "进行无害化处置", .direct⟩
theorem rule_1bb91f5e4999_21 (e : Evidence) :
    documented check_1bb91f5e4999_21 e = true ↔ e.sameVersion = true ∧ e.inScope check_1bb91f5e4999_21.matter = .yes ∧
      e.identified check_1bb91f5e4999_21.basis = .yes ∧ e.fits check_1bb91f5e4999_21.matter check_1bb91f5e4999_21.basis = .yes ∧
      condition check_1bb91f5e4999_21.mode e = true ∧ e.performed check_1bb91f5e4999_21.basis check_1bb91f5e4999_21.action = .yes :=
  documented_iff check_1bb91f5e4999_21 e
example : tests check_1bb91f5e4999_21 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第二条（节选）　涉及土壤污染防治、林地管理、湿地保护，以及土地所有权和使用权的权属及其登记等内容的，依照有关法律、法规规定执行。
转引依据与办理记录
-/
def check_0cca74435909_2 : Rule :=
  ⟨"涉及土壤污染防治、林地管理、湿地保护，以及土地所有权和使用权的权属及其登记等内容的，", "有关法律、法规规定", "执行", .direct⟩
theorem rule_0cca74435909_2 (e : Evidence) :
    documented check_0cca74435909_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_0cca74435909_2.matter = .yes ∧
      e.identified check_0cca74435909_2.basis = .yes ∧ e.fits check_0cca74435909_2.matter check_0cca74435909_2.basis = .yes ∧
      condition check_0cca74435909_2.mode e = true ∧ e.performed check_0cca74435909_2.basis check_0cca74435909_2.action = .yes :=
  documented_iff check_0cca74435909_2 e
example : tests check_0cca74435909_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第十三条（节选）　因国家重大战略调整，国家和自治区重大能源、交通、水利等基础设施以及其他重大工程建设项目或者行政区划调整等确需修改国土空间规划的，经原审批机关同意后按照法定程序进行。
转引依据与办理记录
-/
def check_0cca74435909_13 : Rule :=
  ⟨"因国家重大战略调整，国家和自治区重大能源、交通、水利等基础设施以及其他重大工程建设项目或者行政区划调整等确需修改国土空间规划的，经原审批机关同意后", "法定程序", "进行", .direct⟩
theorem rule_0cca74435909_13 (e : Evidence) :
    documented check_0cca74435909_13 e = true ↔ e.sameVersion = true ∧ e.inScope check_0cca74435909_13.matter = .yes ∧
      e.identified check_0cca74435909_13.basis = .yes ∧ e.fits check_0cca74435909_13.matter check_0cca74435909_13.basis = .yes ∧
      condition check_0cca74435909_13.mode e = true ∧ e.performed check_0cca74435909_13.basis check_0cca74435909_13.action = .yes :=
  documented_iff check_0cca74435909_13 e
example : tests check_0cca74435909_13 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第三十条（节选）　建设项目占用国土空间规划确定的未利用地转为建设用地的，按照农用地转为建设用地的规定办理审批手续。
转引依据与办理记录
-/
def check_0cca74435909_30 : Rule :=
  ⟨"建设项目占用国土空间规划确定的未利用地转为建设用地的，", "农用地转为建设用地的规定", "办理审批手续", .direct⟩
theorem rule_0cca74435909_30 (e : Evidence) :
    documented check_0cca74435909_30 e = true ↔ e.sameVersion = true ∧ e.inScope check_0cca74435909_30.matter = .yes ∧
      e.identified check_0cca74435909_30.basis = .yes ∧ e.fits check_0cca74435909_30.matter check_0cca74435909_30.basis = .yes ∧
      condition check_0cca74435909_30.mode e = true ∧ e.performed check_0cca74435909_30.basis check_0cca74435909_30.action = .yes :=
  documented_iff check_0cca74435909_30 e
example : tests check_0cca74435909_30 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第三十一条（节选）　社会稳定风险评估的程序和要求按照国家和自治区有关规定执行。
转引依据与办理记录
-/
def check_0cca74435909_31 : Rule :=
  ⟨"社会稳定风险评估的程序和要求", "国家和自治区有关规定", "执行", .direct⟩
theorem rule_0cca74435909_31 (e : Evidence) :
    documented check_0cca74435909_31 e = true ↔ e.sameVersion = true ∧ e.inScope check_0cca74435909_31.matter = .yes ∧
      e.identified check_0cca74435909_31.basis = .yes ∧ e.fits check_0cca74435909_31.matter check_0cca74435909_31.basis = .yes ∧
      condition check_0cca74435909_31.mode e = true ∧ e.performed check_0cca74435909_31.basis check_0cca74435909_31.action = .yes :=
  documented_iff check_0cca74435909_31 e
example : tests check_0cca74435909_31 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第四十三条（节选）　地下空间建设用地使用权的取得方式和使用年限，参照在地表设立的建设用地使用权规定执行。
参照依据与可比性记录
-/
def check_0cca74435909_43 : Rule :=
  ⟨"地下空间建设用地使用权的取得方式和使用年限，", "在地表设立的建设用地使用权规定", "执行", .reference⟩
theorem rule_0cca74435909_43 (e : Evidence) :
    documented check_0cca74435909_43 e = true ↔ e.sameVersion = true ∧ e.inScope check_0cca74435909_43.matter = .yes ∧
      e.identified check_0cca74435909_43.basis = .yes ∧ e.fits check_0cca74435909_43.matter check_0cca74435909_43.basis = .yes ∧
      condition check_0cca74435909_43.mode e = true ∧ e.performed check_0cca74435909_43.basis check_0cca74435909_43.action = .yes :=
  documented_iff check_0cca74435909_43 e
example : tests check_0cca74435909_43 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第二十九条（节选）　土壤污染状况调查、风险评估活动、风险管控效果评估、修复效果评估等活动，应当按照国家规定编制相应的调查、评估报告。
转引依据与办理记录
-/
def check_47c7ed41ecfb_29 : Rule :=
  ⟨"土壤污染状况调查、风险评估活动、风险管控效果评估、修复效果评估等活动，应当", "国家规定", "编制相应的调查、评估报告", .direct⟩
theorem rule_47c7ed41ecfb_29 (e : Evidence) :
    documented check_47c7ed41ecfb_29 e = true ↔ e.sameVersion = true ∧ e.inScope check_47c7ed41ecfb_29.matter = .yes ∧
      e.identified check_47c7ed41ecfb_29.basis = .yes ∧ e.fits check_47c7ed41ecfb_29.matter check_47c7ed41ecfb_29.basis = .yes ∧
      condition check_47c7ed41ecfb_29.mode e = true ∧ e.performed check_47c7ed41ecfb_29.basis check_47c7ed41ecfb_29.action = .yes :=
  documented_iff check_47c7ed41ecfb_29 e
example : tests check_47c7ed41ecfb_29 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第四十七条（节选）　对建设用地土壤污染风险管控和修复名录中的地块，土壤污染责任人应当按照国家和自治区有关规定以及土壤污染风险评估报告的要求，制定风险管控方案，报设区的市人民政府生态环境主管部门备案并组织实施。
转引依据与办理记录
-/
def check_47c7ed41ecfb_47 : Rule :=
  ⟨"对建设用地土壤污染风险管控和修复名录中的地块，土壤污染责任人应当", "国家和自治区有关规定以及土壤污染风险评估报告的要求", "制定风险管控方案，报设区的市人民政府生态环境主管部门备案并组织实施", .direct⟩
theorem rule_47c7ed41ecfb_47 (e : Evidence) :
    documented check_47c7ed41ecfb_47 e = true ↔ e.sameVersion = true ∧ e.inScope check_47c7ed41ecfb_47.matter = .yes ∧
      e.identified check_47c7ed41ecfb_47.basis = .yes ∧ e.fits check_47c7ed41ecfb_47.matter check_47c7ed41ecfb_47.basis = .yes ∧
      condition check_47c7ed41ecfb_47.mode e = true ∧ e.performed check_47c7ed41ecfb_47.basis check_47c7ed41ecfb_47.action = .yes :=
  documented_iff check_47c7ed41ecfb_47 e
example : tests check_47c7ed41ecfb_47 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fb295a81f76
原文节选
第七条（节选）　设立地方金融组织从事相关金融业务以及地方金融组织变更、终止，应当按照国家有关规定办理相关批准、授权、备案等手续。
转引依据与办理记录
-/
def check_5d3eb1b531dd_7 : Rule :=
  ⟨"设立地方金融组织从事相关金融业务以及地方金融组织变更、终止，应当", "国家有关规定", "办理相关批准、授权、备案等手续", .direct⟩
theorem rule_5d3eb1b531dd_7 (e : Evidence) :
    documented check_5d3eb1b531dd_7 e = true ↔ e.sameVersion = true ∧ e.inScope check_5d3eb1b531dd_7.matter = .yes ∧
      e.identified check_5d3eb1b531dd_7.basis = .yes ∧ e.fits check_5d3eb1b531dd_7.matter check_5d3eb1b531dd_7.basis = .yes ∧
      condition check_5d3eb1b531dd_7.mode e = true ∧ e.performed check_5d3eb1b531dd_7.basis check_5d3eb1b531dd_7.action = .yes :=
  documented_iff check_5d3eb1b531dd_7 e
example : tests check_5d3eb1b531dd_7 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265aa2a9f
原文节选
第二十一条（节选）　转让以划拨方式取得土地使用权的房地产开发项目，应当依照《中华人民共和国城市房地产管理法》规定办理有关手续。
转引依据与办理记录
-/
def check_9dd09d1d19e5_21 : Rule :=
  ⟨"转让以划拨方式取得土地使用权的房地产开发项目，应当", "《中华人民共和国城市房地产管理法》规定", "办理有关手续", .direct⟩
theorem rule_9dd09d1d19e5_21 (e : Evidence) :
    documented check_9dd09d1d19e5_21 e = true ↔ e.sameVersion = true ∧ e.inScope check_9dd09d1d19e5_21.matter = .yes ∧
      e.identified check_9dd09d1d19e5_21.basis = .yes ∧ e.fits check_9dd09d1d19e5_21.matter check_9dd09d1d19e5_21.basis = .yes ∧
      condition check_9dd09d1d19e5_21.mode e = true ∧ e.performed check_9dd09d1d19e5_21.basis check_9dd09d1d19e5_21.action = .yes :=
  documented_iff check_9dd09d1d19e5_21 e
example : tests check_9dd09d1d19e5_21 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265aa2a9f
原文节选
第二十二条（节选）　商品房预购人有权在接到书面通知之日起三十日内，提出解除原商品房预售合同，并要求预售人按照原商品房预售合同的约定承担违约责任。
转引依据与办理记录
-/
def check_9dd09d1d19e5_22 : Rule :=
  ⟨"商品房预购人有权在接到书面通知之日起三十日内，提出解除原商品房预售合同，并要求预售人", "原商品房预售合同的约定", "承担违约责任", .direct⟩
theorem rule_9dd09d1d19e5_22 (e : Evidence) :
    documented check_9dd09d1d19e5_22 e = true ↔ e.sameVersion = true ∧ e.inScope check_9dd09d1d19e5_22.matter = .yes ∧
      e.identified check_9dd09d1d19e5_22.basis = .yes ∧ e.fits check_9dd09d1d19e5_22.matter check_9dd09d1d19e5_22.basis = .yes ∧
      condition check_9dd09d1d19e5_22.mode e = true ∧ e.performed check_9dd09d1d19e5_22.basis check_9dd09d1d19e5_22.action = .yes :=
  documented_iff check_9dd09d1d19e5_22 e
example : tests check_9dd09d1d19e5_22 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265aa2a9f
原文节选
第三十七条（节选）　违反本条例第二十九条第一款规定，挪用商品房预售所得款项，造成商品房不能按预售合同约定的时间交付使用的，应当按照预售合同的约定承担违约责任。
转引依据与办理记录
-/
def check_9dd09d1d19e5_37 : Rule :=
  ⟨"违反本条例第二十九条第一款规定，挪用商品房预售所得款项，造成商品房不能按预售合同约定的时间交付使用的，应当", "预售合同的约定", "承担违约责任", .direct⟩
theorem rule_9dd09d1d19e5_37 (e : Evidence) :
    documented check_9dd09d1d19e5_37 e = true ↔ e.sameVersion = true ∧ e.inScope check_9dd09d1d19e5_37.matter = .yes ∧
      e.identified check_9dd09d1d19e5_37.basis = .yes ∧ e.fits check_9dd09d1d19e5_37.matter check_9dd09d1d19e5_37.basis = .yes ∧
      condition check_9dd09d1d19e5_37.mode e = true ∧ e.performed check_9dd09d1d19e5_37.basis check_9dd09d1d19e5_37.action = .yes :=
  documented_iff check_9dd09d1d19e5_37 e
example : tests check_9dd09d1d19e5_37 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265aa2a9f
原文节选
第四十二条（节选）　在城市规划区外的国有土地上从事房地产开发经营活动和实施房地产开发经营管理，参照本条例执行。
参照依据与可比性记录
-/
def check_9dd09d1d19e5_42 : Rule :=
  ⟨"在城市规划区外的国有土地上从事房地产开发经营活动和实施房地产开发经营管理，", "本条例", "执行", .reference⟩
theorem rule_9dd09d1d19e5_42 (e : Evidence) :
    documented check_9dd09d1d19e5_42 e = true ↔ e.sameVersion = true ∧ e.inScope check_9dd09d1d19e5_42.matter = .yes ∧
      e.identified check_9dd09d1d19e5_42.basis = .yes ∧ e.fits check_9dd09d1d19e5_42.matter check_9dd09d1d19e5_42.basis = .yes ∧
      condition check_9dd09d1d19e5_42.mode e = true ∧ e.performed check_9dd09d1d19e5_42.basis check_9dd09d1d19e5_42.action = .yes :=
  documented_iff check_9dd09d1d19e5_42 e
example : tests check_9dd09d1d19e5_42 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《广西壮族自治区外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e56ce32479
原文节选
第三条（节选）　外商投资企业的职工有权依照《中华人民共和国工会法》的规定，建立工会组织，开展工会活动。
转引依据与办理记录
-/
def check_56290dbb403d_3 : Rule :=
  ⟨"外商投资企业的职工有权", "《中华人民共和国工会法》的规定", "建立工会组织，开展工会活动", .direct⟩
theorem rule_56290dbb403d_3 (e : Evidence) :
    documented check_56290dbb403d_3 e = true ↔ e.sameVersion = true ∧ e.inScope check_56290dbb403d_3.matter = .yes ∧
      e.identified check_56290dbb403d_3.basis = .yes ∧ e.fits check_56290dbb403d_3.matter check_56290dbb403d_3.basis = .yes ∧
      condition check_56290dbb403d_3.mode e = true ∧ e.performed check_56290dbb403d_3.basis check_56290dbb403d_3.action = .yes :=
  documented_iff check_56290dbb403d_3 e
example : tests check_56290dbb403d_3 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e56ce32479
原文节选
第三十四条（节选）　华侨和港、澳、台同胞在本自治区行政区域内举办的合资、合作、独资经营企业，参照本条例执行。
参照依据与可比性记录
-/
def check_56290dbb403d_34 : Rule :=
  ⟨"华侨和港、澳、台同胞在本自治区行政区域内举办的合资、合作、独资经营企业，", "本条例", "执行", .reference⟩
theorem rule_56290dbb403d_34 (e : Evidence) :
    documented check_56290dbb403d_34 e = true ↔ e.sameVersion = true ∧ e.inScope check_56290dbb403d_34.matter = .yes ∧
      e.identified check_56290dbb403d_34.basis = .yes ∧ e.fits check_56290dbb403d_34.matter check_56290dbb403d_34.basis = .yes ∧
      condition check_56290dbb403d_34.mode e = true ∧ e.performed check_56290dbb403d_34.basis check_56290dbb403d_34.action = .yes :=
  documented_iff check_56290dbb403d_34 e
example : tests check_56290dbb403d_34 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第五十条（节选）　自治区按照国家规定设立数据交易场所。
转引依据与办理记录
-/
def check_78b8edc354ce_50 : Rule :=
  ⟨"自治区", "国家规定", "设立数据交易场所", .direct⟩
theorem rule_78b8edc354ce_50 (e : Evidence) :
    documented check_78b8edc354ce_50 e = true ↔ e.sameVersion = true ∧ e.inScope check_78b8edc354ce_50.matter = .yes ∧
      e.identified check_78b8edc354ce_50.basis = .yes ∧ e.fits check_78b8edc354ce_50.matter check_78b8edc354ce_50.basis = .yes ∧
      condition check_78b8edc354ce_50.mode e = true ∧ e.performed check_78b8edc354ce_50.basis check_78b8edc354ce_50.action = .yes :=
  documented_iff check_78b8edc354ce_50 e
example : tests check_78b8edc354ce_50 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第六十四条（节选）　自治区按照高水平共建西部陆海新通道和全面对接粤港澳大湾区发展要求，加强与其他省、自治区、直辖市数据交流合作。
转引依据与办理记录
-/
def check_78b8edc354ce_64 : Rule :=
  ⟨"自治区", "高水平共建西部陆海新通道和全面对接粤港澳大湾区发展要求", "加强与其他省、自治区、直辖市数据交流合作", .direct⟩
theorem rule_78b8edc354ce_64 (e : Evidence) :
    documented check_78b8edc354ce_64 e = true ↔ e.sameVersion = true ∧ e.inScope check_78b8edc354ce_64.matter = .yes ∧
      e.identified check_78b8edc354ce_64.basis = .yes ∧ e.fits check_78b8edc354ce_64.matter check_78b8edc354ce_64.basis = .yes ∧
      condition check_78b8edc354ce_64.mode e = true ∧ e.performed check_78b8edc354ce_64.basis check_78b8edc354ce_64.action = .yes :=
  documented_iff check_78b8edc354ce_64 e
example : tests check_78b8edc354ce_64 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee93eb2e60
原文节选
第二十一条（节选）　自治区按照国务院规定，建立义务教育经费保障机制，保证义务教育制度的实施。
转引依据与办理记录
-/
def check_ef1d1c65a24d_21 : Rule :=
  ⟨"自治区", "国务院规定", "建立义务教育经费保障机制，保证义务教育制度的实施", .direct⟩
theorem rule_ef1d1c65a24d_21 (e : Evidence) :
    documented check_ef1d1c65a24d_21 e = true ↔ e.sameVersion = true ∧ e.inScope check_ef1d1c65a24d_21.matter = .yes ∧
      e.identified check_ef1d1c65a24d_21.basis = .yes ∧ e.fits check_ef1d1c65a24d_21.matter check_ef1d1c65a24d_21.basis = .yes ∧
      condition check_ef1d1c65a24d_21.mode e = true ∧ e.performed check_ef1d1c65a24d_21.basis check_ef1d1c65a24d_21.action = .yes :=
  documented_iff check_ef1d1c65a24d_21 e
example : tests check_ef1d1c65a24d_21 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5fa508f340e
原文节选
第二十九条（节选）　代表资格的终止，按照代表法第四十九条、第五十条的规定处理。
转引依据与办理记录
-/
def check_ffa403c61c12_29 : Rule :=
  ⟨"代表资格的终止，", "代表法第四十九条、第五十条的规定", "处理", .direct⟩
theorem rule_ffa403c61c12_29 (e : Evidence) :
    documented check_ffa403c61c12_29 e = true ↔ e.sameVersion = true ∧ e.inScope check_ffa403c61c12_29.matter = .yes ∧
      e.identified check_ffa403c61c12_29.basis = .yes ∧ e.fits check_ffa403c61c12_29.matter check_ffa403c61c12_29.basis = .yes ∧
      condition check_ffa403c61c12_29.mode e = true ∧ e.performed check_ffa403c61c12_29.basis check_ffa403c61c12_29.action = .yes :=
  documented_iff check_ffa403c61c12_29 e
example : tests check_ffa403c61c12_29 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5a3dc103372
原文节选
第十四条（节选）　拆迁安置办法依照国家、自治区有关规定执行。
转引依据与办理记录
-/
def check_88f858509487_14 : Rule :=
  ⟨"拆迁安置办法", "国家、自治区有关规定", "执行", .direct⟩
theorem rule_88f858509487_14 (e : Evidence) :
    documented check_88f858509487_14 e = true ↔ e.sameVersion = true ∧ e.inScope check_88f858509487_14.matter = .yes ∧
      e.identified check_88f858509487_14.basis = .yes ∧ e.fits check_88f858509487_14.matter check_88f858509487_14.basis = .yes ∧
      condition check_88f858509487_14.mode e = true ∧ e.performed check_88f858509487_14.basis check_88f858509487_14.action = .yes :=
  documented_iff check_88f858509487_14 e
example : tests check_88f858509487_14 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a4740092c
原文节选
第十九条（节选）　乡（镇）农业技术推广机构的专业科技人员自到职之日起，按照国家和自治区有关规定享受浮动工资待遇。
转引依据与办理记录
-/
def check_6397d64f1279_19 : Rule :=
  ⟨"乡（镇）农业技术推广机构的专业科技人员自到职之日起，", "国家和自治区有关规定", "享受浮动工资待遇", .direct⟩
theorem rule_6397d64f1279_19 (e : Evidence) :
    documented check_6397d64f1279_19 e = true ↔ e.sameVersion = true ∧ e.inScope check_6397d64f1279_19.matter = .yes ∧
      e.identified check_6397d64f1279_19.basis = .yes ∧ e.fits check_6397d64f1279_19.matter check_6397d64f1279_19.basis = .yes ∧
      condition check_6397d64f1279_19.mode e = true ∧ e.performed check_6397d64f1279_19.basis check_6397d64f1279_19.action = .yes :=
  documented_iff check_6397d64f1279_19 e
example : tests check_6397d64f1279_19 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee98d52e65
原文节选
第二条（节选）　少数民族语言文字的使用依照有关法律法规的规定执行。
转引依据与办理记录
-/
def check_598f5d1b749b_2 : Rule :=
  ⟨"少数民族语言文字的使用", "有关法律法规的规定", "执行", .direct⟩
theorem rule_598f5d1b749b_2 (e : Evidence) :
    documented check_598f5d1b749b_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_598f5d1b749b_2.matter = .yes ∧
      e.identified check_598f5d1b749b_2.basis = .yes ∧ e.fits check_598f5d1b749b_2.matter check_598f5d1b749b_2.basis = .yes ∧
      condition check_598f5d1b749b_2.mode e = true ∧ e.performed check_598f5d1b749b_2.basis check_598f5d1b749b_2.action = .yes :=
  documented_iff check_598f5d1b749b_2 e
example : tests check_598f5d1b749b_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee98d52e65
原文节选
第十八条（节选）　名称牌、标志牌、公文函件、公章、证件等，需要同时使用壮文和汉字的，其排列位置、顺序按照本自治区有关规定执行。
转引依据与办理记录
-/
def check_598f5d1b749b_18 : Rule :=
  ⟨"名称牌、标志牌、公文函件、公章、证件等，需要同时使用壮文和汉字的，其排列位置、顺序", "本自治区有关规定", "执行", .direct⟩
theorem rule_598f5d1b749b_18 (e : Evidence) :
    documented check_598f5d1b749b_18 e = true ↔ e.sameVersion = true ∧ e.inScope check_598f5d1b749b_18.matter = .yes ∧
      e.identified check_598f5d1b749b_18.basis = .yes ∧ e.fits check_598f5d1b749b_18.matter check_598f5d1b749b_18.basis = .yes ∧
      condition check_598f5d1b749b_18.mode e = true ∧ e.performed check_598f5d1b749b_18.basis check_598f5d1b749b_18.action = .yes :=
  documented_iff check_598f5d1b749b_18 e
example : tests check_598f5d1b749b_18 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第四十条（节选）　在乡、村庄规划区内的国有建设用地上进行建设的，应当纳入所在城市、镇总体规划，并按照本办法第二十二条至第三十六条的规定办理有关规划许可。
转引依据与办理记录
-/
def check_eb01f3285929_40 : Rule :=
  ⟨"在乡、村庄规划区内的国有建设用地上进行建设的，应当纳入所在城市、镇总体规划，并", "本办法第二十二条至第三十六条的规定", "办理有关规划许可", .direct⟩
theorem rule_eb01f3285929_40 (e : Evidence) :
    documented check_eb01f3285929_40 e = true ↔ e.sameVersion = true ∧ e.inScope check_eb01f3285929_40.matter = .yes ∧
      e.identified check_eb01f3285929_40.basis = .yes ∧ e.fits check_eb01f3285929_40.matter check_eb01f3285929_40.basis = .yes ∧
      condition check_eb01f3285929_40.mode e = true ∧ e.performed check_eb01f3285929_40.basis check_eb01f3285929_40.action = .yes :=
  documented_iff check_eb01f3285929_40 e
example : tests check_eb01f3285929_40 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0744ee2736ff
原文节选
第九条（节选）　工会专职工作人员的人数由工会与企业、事业单位、社会组织参照职工总数千分之三的比例协商确定。
参照依据与可比性记录
-/
def check_2b85398524fc_9 : Rule :=
  ⟨"工会专职工作人员的人数由工会与企业、事业单位、社会组织", "职工总数千分之三的比例", "协商确定", .reference⟩
theorem rule_2b85398524fc_9 (e : Evidence) :
    documented check_2b85398524fc_9 e = true ↔ e.sameVersion = true ∧ e.inScope check_2b85398524fc_9.matter = .yes ∧
      e.identified check_2b85398524fc_9.basis = .yes ∧ e.fits check_2b85398524fc_9.matter check_2b85398524fc_9.basis = .yes ∧
      condition check_2b85398524fc_9.mode e = true ∧ e.performed check_2b85398524fc_9.basis check_2b85398524fc_9.action = .yes :=
  documented_iff check_2b85398524fc_9 e
example : tests check_2b85398524fc_9 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0744ee2736ff
原文节选
第三十四条（节选）　各级地方总工会、产业工会及其所属事业单位的工作人员以及离休、退休人员的工资和各项保险、福利待遇等，按照国家和自治区的有关规定执行。
转引依据与办理记录
-/
def check_2b85398524fc_34 : Rule :=
  ⟨"各级地方总工会、产业工会及其所属事业单位的工作人员以及离休、退休人员的工资和各项保险、福利待遇等，", "国家和自治区的有关规定", "执行", .direct⟩
theorem rule_2b85398524fc_34 (e : Evidence) :
    documented check_2b85398524fc_34 e = true ↔ e.sameVersion = true ∧ e.inScope check_2b85398524fc_34.matter = .yes ∧
      e.identified check_2b85398524fc_34.basis = .yes ∧ e.fits check_2b85398524fc_34.matter check_2b85398524fc_34.basis = .yes ∧
      condition check_2b85398524fc_34.mode e = true ∧ e.performed check_2b85398524fc_34.basis check_2b85398524fc_34.action = .yes :=
  documented_iff check_2b85398524fc_34 e
example : tests check_2b85398524fc_34 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841d9a7015a
原文节选
第十一条（节选）　县级以上人民政府按照自治区规定的标准，对收入低于当地最低生活保障线的归侨给予生活困难补助费。
转引依据与办理记录
-/
def check_fc59ea3c9b87_11 : Rule :=
  ⟨"县级以上人民政府", "自治区规定的标准", "对收入低于当地最低生活保障线的归侨给予生活困难补助费", .direct⟩
theorem rule_fc59ea3c9b87_11 (e : Evidence) :
    documented check_fc59ea3c9b87_11 e = true ↔ e.sameVersion = true ∧ e.inScope check_fc59ea3c9b87_11.matter = .yes ∧
      e.identified check_fc59ea3c9b87_11.basis = .yes ∧ e.fits check_fc59ea3c9b87_11.matter check_fc59ea3c9b87_11.basis = .yes ∧
      condition check_fc59ea3c9b87_11.mode e = true ∧ e.performed check_fc59ea3c9b87_11.basis check_fc59ea3c9b87_11.action = .yes :=
  documented_iff check_fc59ea3c9b87_11 e
example : tests check_fc59ea3c9b87_11 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284177bd00f5
原文节选
第五条（节选）　电子招标投标活动及其监督管理，依照国家有关规定执行。
转引依据与办理记录
-/
def check_a840c81e489b_5 : Rule :=
  ⟨"电子招标投标活动及其监督管理，", "国家有关规定", "执行", .direct⟩
theorem rule_a840c81e489b_5 (e : Evidence) :
    documented check_a840c81e489b_5 e = true ↔ e.sameVersion = true ∧ e.inScope check_a840c81e489b_5.matter = .yes ∧
      e.identified check_a840c81e489b_5.basis = .yes ∧ e.fits check_a840c81e489b_5.matter check_a840c81e489b_5.basis = .yes ∧
      condition check_a840c81e489b_5.mode e = true ∧ e.performed check_a840c81e489b_5.basis check_a840c81e489b_5.action = .yes :=
  documented_iff check_a840c81e489b_5 e
example : tests check_a840c81e489b_5 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2181731e6
原文节选
第十三条（节选）　实行教师职务制度和教师聘任制，具体办法按照国家有关规定执行。
转引依据与办理记录
-/
def check_dc5ccb12a94a_13 : Rule :=
  ⟨"实行教师职务制度和教师聘任制，具体办法", "国家有关规定", "执行", .direct⟩
theorem rule_dc5ccb12a94a_13 (e : Evidence) :
    documented check_dc5ccb12a94a_13 e = true ↔ e.sameVersion = true ∧ e.inScope check_dc5ccb12a94a_13.matter = .yes ∧
      e.identified check_dc5ccb12a94a_13.basis = .yes ∧ e.fits check_dc5ccb12a94a_13.matter check_dc5ccb12a94a_13.basis = .yes ∧
      condition check_dc5ccb12a94a_13.mode e = true ∧ e.performed check_dc5ccb12a94a_13.basis check_dc5ccb12a94a_13.action = .yes :=
  documented_iff check_dc5ccb12a94a_13 e
example : tests check_dc5ccb12a94a_13 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2181731e6
原文节选
第二十五条（节选）　教师的工资待遇，按照《中华人民共和国教师法》的有关规定和国家工资制度执行。
转引依据与办理记录
-/
def check_dc5ccb12a94a_25 : Rule :=
  ⟨"教师的工资待遇，", "《中华人民共和国教师法》的有关规定和国家工资制度", "执行", .direct⟩
theorem rule_dc5ccb12a94a_25 (e : Evidence) :
    documented check_dc5ccb12a94a_25 e = true ↔ e.sameVersion = true ∧ e.inScope check_dc5ccb12a94a_25.matter = .yes ∧
      e.identified check_dc5ccb12a94a_25.basis = .yes ∧ e.fits check_dc5ccb12a94a_25.matter check_dc5ccb12a94a_25.basis = .yes ∧
      condition check_dc5ccb12a94a_25.mode e = true ∧ e.performed check_dc5ccb12a94a_25.basis check_dc5ccb12a94a_25.action = .yes :=
  documented_iff check_dc5ccb12a94a_25 e
example : tests check_dc5ccb12a94a_25 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d47ee6db62f5f
原文节选
第三十八条（节选）　村务监督委员会和村民代表以及村民小组组长、副组长的推选，参照《广西壮族自治区村民委员会选举办法》执行。
参照依据与可比性记录
-/
def check_3eb5c590b56d_38 : Rule :=
  ⟨"村务监督委员会和村民代表以及村民小组组长、副组长的推选，", "《广西壮族自治区村民委员会选举办法》", "执行", .reference⟩
theorem rule_3eb5c590b56d_38 (e : Evidence) :
    documented check_3eb5c590b56d_38 e = true ↔ e.sameVersion = true ∧ e.inScope check_3eb5c590b56d_38.matter = .yes ∧
      e.identified check_3eb5c590b56d_38.basis = .yes ∧ e.fits check_3eb5c590b56d_38.matter check_3eb5c590b56d_38.basis = .yes ∧
      condition check_3eb5c590b56d_38.mode e = true ∧ e.performed check_3eb5c590b56d_38.basis check_3eb5c590b56d_38.action = .yes :=
  documented_iff check_3eb5c590b56d_38 e
example : tests check_3eb5c590b56d_38 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5cc67b5305d
原文节选
第六条（节选）　森林生态效益补偿基金的收取、管理按照国家有关规定执行。
转引依据与办理记录
-/
def check_62b6d113b4d1_6 : Rule :=
  ⟨"森林生态效益补偿基金的收取、管理", "国家有关规定", "执行", .direct⟩
theorem rule_62b6d113b4d1_6 (e : Evidence) :
    documented check_62b6d113b4d1_6 e = true ↔ e.sameVersion = true ∧ e.inScope check_62b6d113b4d1_6.matter = .yes ∧
      e.identified check_62b6d113b4d1_6.basis = .yes ∧ e.fits check_62b6d113b4d1_6.matter check_62b6d113b4d1_6.basis = .yes ∧
      condition check_62b6d113b4d1_6.mode e = true ∧ e.performed check_62b6d113b4d1_6.basis check_62b6d113b4d1_6.action = .yes :=
  documented_iff check_62b6d113b4d1_6 e
example : tests check_62b6d113b4d1_6 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5cc67b5305d
原文节选
第二十九条（节选）　进行抚育和更新性质的采伐，应当按照国家和自治区的有关规定执行。
转引依据与办理记录
-/
def check_62b6d113b4d1_29 : Rule :=
  ⟨"进行抚育和更新性质的采伐，应当", "国家和自治区的有关规定", "执行", .direct⟩
theorem rule_62b6d113b4d1_29 (e : Evidence) :
    documented check_62b6d113b4d1_29 e = true ↔ e.sameVersion = true ∧ e.inScope check_62b6d113b4d1_29.matter = .yes ∧
      e.identified check_62b6d113b4d1_29.basis = .yes ∧ e.fits check_62b6d113b4d1_29.matter check_62b6d113b4d1_29.basis = .yes ∧
      condition check_62b6d113b4d1_29.mode e = true ∧ e.performed check_62b6d113b4d1_29.basis check_62b6d113b4d1_29.action = .yes :=
  documented_iff check_62b6d113b4d1_29 e
example : tests check_62b6d113b4d1_29 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed20332cdf
原文节选
第十七条（节选）　特殊教育教师和手语翻译、盲文翻译，按照国家和自治区的规定享受特殊教育津贴。
转引依据与办理记录
-/
def check_aabcd80cb4c1_17 : Rule :=
  ⟨"特殊教育教师和手语翻译、盲文翻译，", "国家和自治区的规定", "享受特殊教育津贴", .direct⟩
theorem rule_aabcd80cb4c1_17 (e : Evidence) :
    documented check_aabcd80cb4c1_17 e = true ↔ e.sameVersion = true ∧ e.inScope check_aabcd80cb4c1_17.matter = .yes ∧
      e.identified check_aabcd80cb4c1_17.basis = .yes ∧ e.fits check_aabcd80cb4c1_17.matter check_aabcd80cb4c1_17.basis = .yes ∧
      condition check_aabcd80cb4c1_17.mode e = true ∧ e.performed check_aabcd80cb4c1_17.basis check_aabcd80cb4c1_17.action = .yes :=
  documented_iff check_aabcd80cb4c1_17 e
example : tests check_aabcd80cb4c1_17 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128590004185e
原文节选
第十二条（节选）　在山区、丘陵区以及水土保持规划确定的容易发生水土流失的其他区域，开办生产建设项目或者从事其他生产建设活动造成水土流失，扰动地表、损坏地貌植被，损坏水土保持设施，不能恢复原有水土保持功能的，应当按照国家和自治区的规定缴纳水土保持补偿费，专项用于水土流失预防和治理。
转引依据与办理记录
-/
def check_02fabbaf05f7_12 : Rule :=
  ⟨"在山区、丘陵区以及水土保持规划确定的容易发生水土流失的其他区域，开办生产建设项目或者从事其他生产建设活动造成水土流失，扰动地表、损坏地貌植被，损坏水土保持设施，不能恢复原有水土保持功能的，应当", "国家和自治区的规定", "缴纳水土保持补偿费，专项用于水土流失预防和治理", .direct⟩
theorem rule_02fabbaf05f7_12 (e : Evidence) :
    documented check_02fabbaf05f7_12 e = true ↔ e.sameVersion = true ∧ e.inScope check_02fabbaf05f7_12.matter = .yes ∧
      e.identified check_02fabbaf05f7_12.basis = .yes ∧ e.fits check_02fabbaf05f7_12.matter check_02fabbaf05f7_12.basis = .yes ∧
      condition check_02fabbaf05f7_12.mode e = true ∧ e.performed check_02fabbaf05f7_12.basis check_02fabbaf05f7_12.action = .yes :=
  documented_iff check_02fabbaf05f7_12 e
example : tests check_02fabbaf05f7_12 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177ceb330f90
原文节选
第二十七条（节选）　水资源费征收标准和具体管理办法，按照国家和自治区有关规定执行。
转引依据与办理记录
-/
def check_1082d7ebd9a5_27 : Rule :=
  ⟨"水资源费征收标准和具体管理办法，", "国家和自治区有关规定", "执行", .direct⟩
theorem rule_1082d7ebd9a5_27 (e : Evidence) :
    documented check_1082d7ebd9a5_27 e = true ↔ e.sameVersion = true ∧ e.inScope check_1082d7ebd9a5_27.matter = .yes ∧
      e.identified check_1082d7ebd9a5_27.basis = .yes ∧ e.fits check_1082d7ebd9a5_27.matter check_1082d7ebd9a5_27.basis = .yes ∧
      condition check_1082d7ebd9a5_27.mode e = true ∧ e.performed check_1082d7ebd9a5_27.basis check_1082d7ebd9a5_27.action = .yes :=
  documented_iff check_1082d7ebd9a5_27 e
example : tests check_1082d7ebd9a5_27 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177ceb330f90
原文节选
第三十条（节选）　取水计量设施发生故障不能正常运行的，取水户应当在三日内向所在地县级人民政府水行政主管部门报告，并按照有关规定及时检修或者更换。
转引依据与办理记录
-/
def check_1082d7ebd9a5_30 : Rule :=
  ⟨"取水计量设施发生故障不能正常运行的，取水户应当在三日内向所在地县级人民政府水行政主管部门报告，并", "有关规定", "及时检修或者更换", .direct⟩
theorem rule_1082d7ebd9a5_30 (e : Evidence) :
    documented check_1082d7ebd9a5_30 e = true ↔ e.sameVersion = true ∧ e.inScope check_1082d7ebd9a5_30.matter = .yes ∧
      e.identified check_1082d7ebd9a5_30.basis = .yes ∧ e.fits check_1082d7ebd9a5_30.matter check_1082d7ebd9a5_30.basis = .yes ∧
      condition check_1082d7ebd9a5_30.mode e = true ∧ e.performed check_1082d7ebd9a5_30.basis check_1082d7ebd9a5_30.action = .yes :=
  documented_iff check_1082d7ebd9a5_30 e
example : tests check_1082d7ebd9a5_30 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161
原文节选
第四十四条（节选）　财产被征用或者征用后毁损、灭失的，应当按照国家和自治区有关规定给予补偿。
转引依据与办理记录
-/
def check_1f21668d2bba_44 : Rule :=
  ⟨"财产被征用或者征用后毁损、灭失的，应当", "国家和自治区有关规定", "给予补偿", .direct⟩
theorem rule_1f21668d2bba_44 (e : Evidence) :
    documented check_1f21668d2bba_44 e = true ↔ e.sameVersion = true ∧ e.inScope check_1f21668d2bba_44.matter = .yes ∧
      e.identified check_1f21668d2bba_44.basis = .yes ∧ e.fits check_1f21668d2bba_44.matter check_1f21668d2bba_44.basis = .yes ∧
      condition check_1f21668d2bba_44.mode e = true ∧ e.performed check_1f21668d2bba_44.basis check_1f21668d2bba_44.action = .yes :=
  documented_iff check_1f21668d2bba_44 e
example : tests check_1f21668d2bba_44 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed50019e30bc3
原文节选
第十五条（节选）　县级以上人民政府及其有关部门对红十字会设立专项人道救助基金可以按照有关规定予以政策支持。
转引依据与办理记录
-/
def check_bedbd3cbe742_15 : Rule :=
  ⟨"县级以上人民政府及其有关部门对红十字会设立专项人道救助基金可以", "有关规定", "予以政策支持", .direct⟩
theorem rule_bedbd3cbe742_15 (e : Evidence) :
    documented check_bedbd3cbe742_15 e = true ↔ e.sameVersion = true ∧ e.inScope check_bedbd3cbe742_15.matter = .yes ∧
      e.identified check_bedbd3cbe742_15.basis = .yes ∧ e.fits check_bedbd3cbe742_15.matter check_bedbd3cbe742_15.basis = .yes ∧
      condition check_bedbd3cbe742_15.mode e = true ∧ e.performed check_bedbd3cbe742_15.basis check_bedbd3cbe742_15.action = .yes :=
  documented_iff check_bedbd3cbe742_15 e
example : tests check_bedbd3cbe742_15 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed50019e30bc3
原文节选
第二十四条（节选）　对在红十字事业中做出突出贡献的单位和个人，按照国家有关规定给予表彰、奖励。
转引依据与办理记录
-/
def check_bedbd3cbe742_24 : Rule :=
  ⟨"对在红十字事业中做出突出贡献的单位和个人，", "国家有关规定", "给予表彰、奖励", .direct⟩
theorem rule_bedbd3cbe742_24 (e : Evidence) :
    documented check_bedbd3cbe742_24 e = true ↔ e.sameVersion = true ∧ e.inScope check_bedbd3cbe742_24.matter = .yes ∧
      e.identified check_bedbd3cbe742_24.basis = .yes ∧ e.fits check_bedbd3cbe742_24.matter check_bedbd3cbe742_24.basis = .yes ∧
      condition check_bedbd3cbe742_24.mode e = true ∧ e.performed check_bedbd3cbe742_24.basis check_bedbd3cbe742_24.action = .yes :=
  documented_iff check_bedbd3cbe742_24 e
example : tests check_bedbd3cbe742_24 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第八条（节选）　各级人民政府和有关部门，对敬老、养老、助老以及维护老年人合法权益、发展老龄事业成绩显著的组织、家庭或者个人，对参与社会发展做出突出贡献的老年人，按照国家和自治区有关规定给予表彰或者奖励。
转引依据与办理记录
-/
def check_d3d3cafba063_8 : Rule :=
  ⟨"各级人民政府和有关部门，对敬老、养老、助老以及维护老年人合法权益、发展老龄事业成绩显著的组织、家庭或者个人，对参与社会发展做出突出贡献的老年人，", "国家和自治区有关规定", "给予表彰或者奖励", .direct⟩
theorem rule_d3d3cafba063_8 (e : Evidence) :
    documented check_d3d3cafba063_8 e = true ↔ e.sameVersion = true ∧ e.inScope check_d3d3cafba063_8.matter = .yes ∧
      e.identified check_d3d3cafba063_8.basis = .yes ∧ e.fits check_d3d3cafba063_8.matter check_d3d3cafba063_8.basis = .yes ∧
      condition check_d3d3cafba063_8.mode e = true ∧ e.performed check_d3d3cafba063_8.basis check_d3d3cafba063_8.action = .yes :=
  documented_iff check_d3d3cafba063_8 e
example : tests check_d3d3cafba063_8 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3a50e6917a1f
原文节选
第八条（节选）　组织宣誓仪式的机关参照本办法第四条、第五条、第六条、第七条的规定确定。
参照依据与可比性记录
-/
def check_4bc314b5ed1b_8 : Rule :=
  ⟨"组织宣誓仪式的机关", "本办法第四条、第五条、第六条、第七条的规定", "确定", .reference⟩
theorem rule_4bc314b5ed1b_8 (e : Evidence) :
    documented check_4bc314b5ed1b_8 e = true ↔ e.sameVersion = true ∧ e.inScope check_4bc314b5ed1b_8.matter = .yes ∧
      e.identified check_4bc314b5ed1b_8.basis = .yes ∧ e.fits check_4bc314b5ed1b_8.matter check_4bc314b5ed1b_8.basis = .yes ∧
      condition check_4bc314b5ed1b_8.mode e = true ∧ e.performed check_4bc314b5ed1b_8.basis check_4bc314b5ed1b_8.action = .yes :=
  documented_iff check_4bc314b5ed1b_8 e
example : tests check_4bc314b5ed1b_8 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第三十九条（节选）　纳入生态公益林地范围内的农村集体所有或者个人所有的林木，依照国家和自治区有关公益林的规定给予补偿。
转引依据与办理记录
-/
def check_43f787d9297f_39 : Rule :=
  ⟨"纳入生态公益林地范围内的农村集体所有或者个人所有的林木，", "国家和自治区有关公益林的规定", "给予补偿", .direct⟩
theorem rule_43f787d9297f_39 (e : Evidence) :
    documented check_43f787d9297f_39 e = true ↔ e.sameVersion = true ∧ e.inScope check_43f787d9297f_39.matter = .yes ∧
      e.identified check_43f787d9297f_39.basis = .yes ∧ e.fits check_43f787d9297f_39.matter check_43f787d9297f_39.basis = .yes ∧
      condition check_43f787d9297f_39.mode e = true ∧ e.performed check_43f787d9297f_39.basis check_43f787d9297f_39.action = .yes :=
  documented_iff check_43f787d9297f_39 e
example : tests check_43f787d9297f_39 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb523e50b224a
原文节选
第二十二条（节选）　具体办法按照国家和自治区有关规定执行。
转引依据与办理记录
-/
def check_6dcfe50c32d3_22 : Rule :=
  ⟨"具体办法", "国家和自治区有关规定", "执行", .direct⟩
theorem rule_6dcfe50c32d3_22 (e : Evidence) :
    documented check_6dcfe50c32d3_22 e = true ↔ e.sameVersion = true ∧ e.inScope check_6dcfe50c32d3_22.matter = .yes ∧
      e.identified check_6dcfe50c32d3_22.basis = .yes ∧ e.fits check_6dcfe50c32d3_22.matter check_6dcfe50c32d3_22.basis = .yes ∧
      condition check_6dcfe50c32d3_22.mode e = true ∧ e.performed check_6dcfe50c32d3_22.basis check_6dcfe50c32d3_22.action = .yes :=
  documented_iff check_6dcfe50c32d3_22 e
example : tests check_6dcfe50c32d3_22 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5424c0124ce
原文节选
第三十条（节选）　工程竣工验收后6个月内，业主应当按照《中华人民共和国档案法》的有关规定，建立健全项目档案，并移交有关档案管理部门。
转引依据与办理记录
-/
def check_e8d6f1c2289c_30 : Rule :=
  ⟨"工程竣工验收后6个月内，业主应当", "《中华人民共和国档案法》的有关规定", "建立健全项目档案，并移交有关档案管理部门", .direct⟩
theorem rule_e8d6f1c2289c_30 (e : Evidence) :
    documented check_e8d6f1c2289c_30 e = true ↔ e.sameVersion = true ∧ e.inScope check_e8d6f1c2289c_30.matter = .yes ∧
      e.identified check_e8d6f1c2289c_30.basis = .yes ∧ e.fits check_e8d6f1c2289c_30.matter check_e8d6f1c2289c_30.basis = .yes ∧
      condition check_e8d6f1c2289c_30.mode e = true ∧ e.performed check_e8d6f1c2289c_30.basis check_e8d6f1c2289c_30.action = .yes :=
  documented_iff check_e8d6f1c2289c_30 e
example : tests check_e8d6f1c2289c_30 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第二十六条（节选）　涉及行政区划调整的，按照法定程序办理。
转引依据与办理记录
-/
def check_be749c895b3d_26 : Rule :=
  ⟨"涉及行政区划调整的，", "法定程序", "办理", .direct⟩
theorem rule_be749c895b3d_26 (e : Evidence) :
    documented check_be749c895b3d_26 e = true ↔ e.sameVersion = true ∧ e.inScope check_be749c895b3d_26.matter = .yes ∧
      e.identified check_be749c895b3d_26.basis = .yes ∧ e.fits check_be749c895b3d_26.matter check_be749c895b3d_26.basis = .yes ∧
      condition check_be749c895b3d_26.mode e = true ∧ e.performed check_be749c895b3d_26.basis check_be749c895b3d_26.action = .yes :=
  documented_iff check_be749c895b3d_26 e
example : tests check_be749c895b3d_26 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第五十七条（节选）　海关特殊监管区和设区的市、县级人民政府批准设立的开发区可以参照本条例执行。
参照依据与可比性记录
-/
def check_be749c895b3d_57 : Rule :=
  ⟨"海关特殊监管区和设区的市、县级人民政府批准设立的开发区可以", "本条例", "执行", .reference⟩
theorem rule_be749c895b3d_57 (e : Evidence) :
    documented check_be749c895b3d_57 e = true ↔ e.sameVersion = true ∧ e.inScope check_be749c895b3d_57.matter = .yes ∧
      e.identified check_be749c895b3d_57.basis = .yes ∧ e.fits check_be749c895b3d_57.matter check_be749c895b3d_57.basis = .yes ∧
      condition check_be749c895b3d_57.mode e = true ∧ e.performed check_be749c895b3d_57.basis check_be749c895b3d_57.action = .yes :=
  documented_iff check_be749c895b3d_57 e
example : tests check_be749c895b3d_57 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《广西壮族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0096fd437b00
原文节选
第十一条（节选）　对在征兵工作中做出突出贡献的组织和个人，按照国家和自治区有关规定给予表彰、奖励。
转引依据与办理记录
-/
def check_e77a4d17dba5_11 : Rule :=
  ⟨"对在征兵工作中做出突出贡献的组织和个人，", "国家和自治区有关规定", "给予表彰、奖励", .direct⟩
theorem rule_e77a4d17dba5_11 (e : Evidence) :
    documented check_e77a4d17dba5_11 e = true ↔ e.sameVersion = true ∧ e.inScope check_e77a4d17dba5_11.matter = .yes ∧
      e.identified check_e77a4d17dba5_11.basis = .yes ∧ e.fits check_e77a4d17dba5_11.matter check_e77a4d17dba5_11.basis = .yes ∧
      condition check_e77a4d17dba5_11.mode e = true ∧ e.performed check_e77a4d17dba5_11.basis check_e77a4d17dba5_11.action = .yes :=
  documented_iff check_e77a4d17dba5_11 e
example : tests check_e77a4d17dba5_11 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174442ee98304e7
原文节选
第三十四条（节选）　对在志愿服务事业发展中做出突出贡献的志愿者、志愿服务组织，由县级以上人民政府或者有关部门按照法律、法规和国家有关规定予以表彰、奖励。
转引依据与办理记录
-/
def check_36cb7aec25a5_34 : Rule :=
  ⟨"对在志愿服务事业发展中做出突出贡献的志愿者、志愿服务组织，由县级以上人民政府或者有关部门", "法律、法规和国家有关规定", "予以表彰、奖励", .direct⟩
theorem rule_36cb7aec25a5_34 (e : Evidence) :
    documented check_36cb7aec25a5_34 e = true ↔ e.sameVersion = true ∧ e.inScope check_36cb7aec25a5_34.matter = .yes ∧
      e.identified check_36cb7aec25a5_34.basis = .yes ∧ e.fits check_36cb7aec25a5_34.matter check_36cb7aec25a5_34.basis = .yes ∧
      condition check_36cb7aec25a5_34.mode e = true ∧ e.performed check_36cb7aec25a5_34.basis check_36cb7aec25a5_34.action = .yes :=
  documented_iff check_36cb7aec25a5_34 e
example : tests check_36cb7aec25a5_34 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第十七条（节选）　贫困村、贫困县的脱贫认定，应当按照国家和自治区规定的程序进行。
转引依据与办理记录
-/
def check_cc06983fe49c_17 : Rule :=
  ⟨"贫困村、贫困县的脱贫认定，应当", "国家和自治区规定的程序", "进行", .direct⟩
theorem rule_cc06983fe49c_17 (e : Evidence) :
    documented check_cc06983fe49c_17 e = true ↔ e.sameVersion = true ∧ e.inScope check_cc06983fe49c_17.matter = .yes ∧
      e.identified check_cc06983fe49c_17.basis = .yes ∧ e.fits check_cc06983fe49c_17.matter check_cc06983fe49c_17.basis = .yes ∧
      condition check_cc06983fe49c_17.mode e = true ∧ e.performed check_cc06983fe49c_17.basis check_cc06983fe49c_17.action = .yes :=
  documented_iff check_cc06983fe49c_17 e
example : tests check_cc06983fe49c_17 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267312ab3
原文节选
第三十三条（节选）　各部门建立的技术开发机构（包括各类科技开发中心、民营科技型机构、技术交流站、技术推广站），经自治区技术市场主管机关核准，其技术贸易收入按照国家和自治区有关规定享受税收优惠。
转引依据与办理记录
-/
def check_c787f8783220_33 : Rule :=
  ⟨"各部门建立的技术开发机构（包括各类科技开发中心、民营科技型机构、技术交流站、技术推广站），经自治区技术市场主管机关核准，其技术贸易收入", "国家和自治区有关规定", "享受税收优惠", .direct⟩
theorem rule_c787f8783220_33 (e : Evidence) :
    documented check_c787f8783220_33 e = true ↔ e.sameVersion = true ∧ e.inScope check_c787f8783220_33.matter = .yes ∧
      e.identified check_c787f8783220_33.basis = .yes ∧ e.fits check_c787f8783220_33.matter check_c787f8783220_33.basis = .yes ∧
      condition check_c787f8783220_33.mode e = true ∧ e.performed check_c787f8783220_33.basis check_c787f8783220_33.action = .yes :=
  documented_iff check_c787f8783220_33 e
example : tests check_c787f8783220_33 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267312ab3
原文节选
第四十条（节选）　违反本条例第十五条、第十六条规定的，由市场监督管理部门依照《中华人民共和国广告法》的有关规定处理。
转引依据与办理记录
-/
def check_c787f8783220_40 : Rule :=
  ⟨"违反本条例第十五条、第十六条规定的，由市场监督管理部门", "《中华人民共和国广告法》的有关规定", "处理", .direct⟩
theorem rule_c787f8783220_40 (e : Evidence) :
    documented check_c787f8783220_40 e = true ↔ e.sameVersion = true ∧ e.inScope check_c787f8783220_40.matter = .yes ∧
      e.identified check_c787f8783220_40.basis = .yes ∧ e.fits check_c787f8783220_40.matter check_c787f8783220_40.basis = .yes ∧
      condition check_c787f8783220_40.mode e = true ∧ e.performed check_c787f8783220_40.basis check_c787f8783220_40.action = .yes :=
  documented_iff check_c787f8783220_40 e
example : tests check_c787f8783220_40 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
