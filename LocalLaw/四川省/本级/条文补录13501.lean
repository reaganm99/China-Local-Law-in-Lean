import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《四川省《中华人民共和国归侨侨眷权益保护法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128849a9d3cb1
原文节选
第八条（节选）　归侨、侨眷兴办公益事业，或者接受海外捐赠用于公益事业的，按照国家有关法律法规及《四川省华侨捐赠条例》办理，依法减征或者免征关税和进口环节增值税。
转引依据与办理记录
-/
def check_140b3322df49_8 : Rule :=
  ⟨"归侨、侨眷兴办公益事业，或者接受海外捐赠用于公益事业的，", "国家有关法律法规及《四川省华侨捐赠条例》", "办理，依法减征或者免征关税和进口环节增值税", .direct⟩
theorem rule_140b3322df49_8 (e : Evidence) :
    documented check_140b3322df49_8 e = true ↔ e.sameVersion = true ∧ e.inScope check_140b3322df49_8.matter = .yes ∧
      e.identified check_140b3322df49_8.basis = .yes ∧ e.fits check_140b3322df49_8.matter check_140b3322df49_8.basis = .yes ∧
      condition check_140b3322df49_8.mode e = true ∧ e.performed check_140b3322df49_8.basis check_140b3322df49_8.action = .yes :=
  documented_iff check_140b3322df49_8 e
example : tests check_140b3322df49_8 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《四川省《中华人民共和国矿山安全法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e89d6610
原文节选
第三十一条（节选）　违反本办法其他规定的，按照《中华人民共和国矿山安全法》、《中华人民共和国矿山安全法实施条例》和《四川省劳动安全条例》的规定处理。
转引依据与办理记录
-/
def check_c96271d04ce1_31 : Rule :=
  ⟨"违反本办法其他规定的，", "《中华人民共和国矿山安全法》、《中华人民共和国矿山安全法实施条例》和《四川省劳动安全条例》的规定", "处理", .direct⟩
theorem rule_c96271d04ce1_31 (e : Evidence) :
    documented check_c96271d04ce1_31 e = true ↔ e.sameVersion = true ∧ e.inScope check_c96271d04ce1_31.matter = .yes ∧
      e.identified check_c96271d04ce1_31.basis = .yes ∧ e.fits check_c96271d04ce1_31.matter check_c96271d04ce1_31.basis = .yes ∧
      condition check_c96271d04ce1_31.mode e = true ∧ e.performed check_c96271d04ce1_31.basis check_c96271d04ce1_31.action = .yes :=
  documented_iff check_c96271d04ce1_31 e
example : tests check_c96271d04ce1_31 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《四川省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8ef0a3f51d49
原文节选
第四十五条（节选）　中国共产党农村基层组织，按照中国共产党章程和有关规定发挥全面领导作用。
转引依据与办理记录
-/
def check_4f55605d201f_45 : Rule :=
  ⟨"中国共产党农村基层组织，", "中国共产党章程和有关规定", "发挥全面领导作用", .direct⟩
theorem rule_4f55605d201f_45 (e : Evidence) :
    documented check_4f55605d201f_45 e = true ↔ e.sameVersion = true ∧ e.inScope check_4f55605d201f_45.matter = .yes ∧
      e.identified check_4f55605d201f_45.basis = .yes ∧ e.fits check_4f55605d201f_45.matter check_4f55605d201f_45.basis = .yes ∧
      condition check_4f55605d201f_45.mode e = true ∧ e.performed check_4f55605d201f_45.basis check_4f55605d201f_45.action = .yes :=
  documented_iff check_4f55605d201f_45 e
example : tests check_4f55605d201f_45 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《四川省公民旁听省人民代表大会及其常务委员会会议规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0b8104325fc
原文节选
第五条（节选）　公民申请旁听会议，可以通过现场报名、网络或者电话传真等方式，在公告的报名时间内，并按照公告要求提供相关材料后进行报名。
转引依据与办理记录
-/
def check_b5e5433c1ca5_5 : Rule :=
  ⟨"公民申请旁听会议，可以通过现场报名、网络或者电话传真等方式，在公告的报名时间内，并", "公告要求", "提供相关材料后进行报名", .direct⟩
theorem rule_b5e5433c1ca5_5 (e : Evidence) :
    documented check_b5e5433c1ca5_5 e = true ↔ e.sameVersion = true ∧ e.inScope check_b5e5433c1ca5_5.matter = .yes ∧
      e.identified check_b5e5433c1ca5_5.basis = .yes ∧ e.fits check_b5e5433c1ca5_5.matter check_b5e5433c1ca5_5.basis = .yes ∧
      condition check_b5e5433c1ca5_5.mode e = true ∧ e.performed check_b5e5433c1ca5_5.basis check_b5e5433c1ca5_5.action = .yes :=
  documented_iff check_b5e5433c1ca5_5 e
example : tests check_b5e5433c1ca5_5 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《四川省农村机电提灌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288573c53d53
原文节选
第四十四条（节选）　水利行政主管部门管理的机电提灌站，依照有关水利工程的法律、法规进行管理。
转引依据与办理记录
-/
def check_b6471b7a2ca4_44 : Rule :=
  ⟨"水利行政主管部门管理的机电提灌站，", "有关水利工程的法律、法规", "进行管理", .direct⟩
theorem rule_b6471b7a2ca4_44 (e : Evidence) :
    documented check_b6471b7a2ca4_44 e = true ↔ e.sameVersion = true ∧ e.inScope check_b6471b7a2ca4_44.matter = .yes ∧
      e.identified check_b6471b7a2ca4_44.basis = .yes ∧ e.fits check_b6471b7a2ca4_44.matter check_b6471b7a2ca4_44.basis = .yes ∧
      condition check_b6471b7a2ca4_44.mode e = true ∧ e.performed check_b6471b7a2ca4_44.basis check_b6471b7a2ca4_44.action = .yes :=
  documented_iff check_b6471b7a2ca4_44 e
example : tests check_b6471b7a2ca4_44 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《四川省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128851feb3d0f
原文节选
第十七条（节选）　捐赠人向本省公益性社会团体和公益性非营利的事业单位捐赠的用于公益事业的进口物资，依照国家法律、行政法规的规定减征或者免征进口关税和进口环节增值税。
转引依据与办理记录
-/
def check_98f9dab39c31_17 : Rule :=
  ⟨"捐赠人向本省公益性社会团体和公益性非营利的事业单位捐赠的用于公益事业的进口物资，", "国家法律、行政法规的规定", "减征或者免征进口关税和进口环节增值税", .direct⟩
theorem rule_98f9dab39c31_17 (e : Evidence) :
    documented check_98f9dab39c31_17 e = true ↔ e.sameVersion = true ∧ e.inScope check_98f9dab39c31_17.matter = .yes ∧
      e.identified check_98f9dab39c31_17.basis = .yes ∧ e.fits check_98f9dab39c31_17.matter check_98f9dab39c31_17.basis = .yes ∧
      condition check_98f9dab39c31_17.mode e = true ∧ e.performed check_98f9dab39c31_17.basis check_98f9dab39c31_17.action = .yes :=
  documented_iff check_98f9dab39c31_17 e
example : tests check_98f9dab39c31_17 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《四川省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd6bc7294e42
原文节选
第七条（节选）　地方各级归国华侨联合会按照其章程开展活动，反映华侨的意见和诉求，做好涉侨纠纷化解工作和法律服务工作，维护华侨的合法权益。
转引依据与办理记录
-/
def check_3b792411e3e0_7 : Rule :=
  ⟨"地方各级归国华侨联合会", "其章程", "开展活动，反映华侨的意见和诉求，做好涉侨纠纷化解工作和法律服务工作，维护华侨的合法权益", .direct⟩
theorem rule_3b792411e3e0_7 (e : Evidence) :
    documented check_3b792411e3e0_7 e = true ↔ e.sameVersion = true ∧ e.inScope check_3b792411e3e0_7.matter = .yes ∧
      e.identified check_3b792411e3e0_7.basis = .yes ∧ e.fits check_3b792411e3e0_7.matter check_3b792411e3e0_7.basis = .yes ∧
      condition check_3b792411e3e0_7.mode e = true ∧ e.performed check_3b792411e3e0_7.basis check_3b792411e3e0_7.action = .yes :=
  documented_iff check_3b792411e3e0_7 e
example : tests check_3b792411e3e0_7 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文节选
第四条（节选）　县级以上地方各级人民代表大会常务委员会坚持以习近平新时代中国特色社会主义思想为指导，贯彻习近平法治思想，坚持党的领导、人民当家作主、依法治国有机统一，坚持有件必备、有备必审、有错必纠，依照法定权限和程序开展规范性文件备案审查工作，保证党中央决策部署贯彻落实，保障宪法和法律实施，保护公民、法人和其他组织的合法权益，维护国家法制统一，促进制定机关提高规范性文件质量。
转引依据与办理记录
-/
def check_7247cfc6f78e_4 : Rule :=
  ⟨"县级以上地方各级人民代表大会常务委员会坚持以习近平新时代中国特色社会主义思想为指导，贯彻习近平法治思想，坚持党的领导、人民当家作主、依法治国有机统一，坚持有件必备、有备必审、有错必纠，", "法定权限和程序", "开展规范性文件备案审查工作，保证党中央决策部署贯彻落实，保障宪法和法律实施，保护公民、法人和其他组织的合法权益，维护国家法制统一，促进制定机关提高规范性文件质量", .direct⟩
theorem rule_7247cfc6f78e_4 (e : Evidence) :
    documented check_7247cfc6f78e_4 e = true ↔ e.sameVersion = true ∧ e.inScope check_7247cfc6f78e_4.matter = .yes ∧
      e.identified check_7247cfc6f78e_4.basis = .yes ∧ e.fits check_7247cfc6f78e_4.matter check_7247cfc6f78e_4.basis = .yes ∧
      condition check_7247cfc6f78e_4.mode e = true ∧ e.performed check_7247cfc6f78e_4.basis check_7247cfc6f78e_4.action = .yes :=
  documented_iff check_7247cfc6f78e_4 e
example : tests check_7247cfc6f78e_4 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文节选
第十七条（节选）　县级以上地方各级人民代表大会常务委员会按照有备必审的要求完善审查工作机制，细化审查内容，规范审查程序，综合运用主动审查、依申请审查、移送审查、专项审查和联合审查等方式，依法对规范性文件开展审查。
转引依据与办理记录
-/
def check_7247cfc6f78e_17 : Rule :=
  ⟨"县级以上地方各级人民代表大会常务委员会", "有备必审的要求", "完善审查工作机制，细化审查内容，规范审查程序，综合运用主动审查、依申请审查、移送审查、专项审查和联合审查等方式，依法对规范性文件开展审查", .direct⟩
theorem rule_7247cfc6f78e_17 (e : Evidence) :
    documented check_7247cfc6f78e_17 e = true ↔ e.sameVersion = true ∧ e.inScope check_7247cfc6f78e_17.matter = .yes ∧
      e.identified check_7247cfc6f78e_17.basis = .yes ∧ e.fits check_7247cfc6f78e_17.matter check_7247cfc6f78e_17.basis = .yes ∧
      condition check_7247cfc6f78e_17.mode e = true ∧ e.performed check_7247cfc6f78e_17.basis check_7247cfc6f78e_17.action = .yes :=
  documented_iff check_7247cfc6f78e_17 e
example : tests check_7247cfc6f78e_17 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《四川省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79c6ba3e7d
原文节选
第十三条（节选）　城镇区域具有排水功能的河道、沟渠的规划、建设、养护和管理，按照国家和省有关法律、法规执行。
转引依据与办理记录
-/
def check_54a1352e089c_13 : Rule :=
  ⟨"城镇区域具有排水功能的河道、沟渠的规划、建设、养护和管理，", "国家和省有关法律、法规", "执行", .direct⟩
theorem rule_54a1352e089c_13 (e : Evidence) :
    documented check_54a1352e089c_13 e = true ↔ e.sameVersion = true ∧ e.inScope check_54a1352e089c_13.matter = .yes ∧
      e.identified check_54a1352e089c_13.basis = .yes ∧ e.fits check_54a1352e089c_13.matter check_54a1352e089c_13.basis = .yes ∧
      condition check_54a1352e089c_13.mode e = true ∧ e.performed check_54a1352e089c_13.basis check_54a1352e089c_13.action = .yes :=
  documented_iff check_54a1352e089c_13 e
example : tests check_54a1352e089c_13 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《四川省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f36017494cbd7bf0187
原文节选
第四十七条（节选）　用人单位为职工办理工伤保险参保手续次日起，在规定的缴费周期内缴纳工伤保险费的，该参保职工发生工伤，由工伤保险基金按照国家和本条例规定的工伤保险待遇项目和标准支付费用。
转引依据与办理记录
-/
def check_0b3ea3538ae3_47 : Rule :=
  ⟨"用人单位为职工办理工伤保险参保手续次日起，在规定的缴费周期内缴纳工伤保险费的，该参保职工发生工伤，由工伤保险基金", "国家和本条例规定的工伤保险待遇项目和标准", "支付费用", .direct⟩
theorem rule_0b3ea3538ae3_47 (e : Evidence) :
    documented check_0b3ea3538ae3_47 e = true ↔ e.sameVersion = true ∧ e.inScope check_0b3ea3538ae3_47.matter = .yes ∧
      e.identified check_0b3ea3538ae3_47.basis = .yes ∧ e.fits check_0b3ea3538ae3_47.matter check_0b3ea3538ae3_47.basis = .yes ∧
      condition check_0b3ea3538ae3_47.mode e = true ∧ e.performed check_0b3ea3538ae3_47.basis check_0b3ea3538ae3_47.action = .yes :=
  documented_iff check_0b3ea3538ae3_47 e
example : tests check_0b3ea3538ae3_47 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《四川省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732275311b
原文节选
第五十三条（节选）　民族自治地方可以根据本条例制定变通规定。
转引依据与办理记录
-/
def check_2ae89507143a_53 : Rule :=
  ⟨"民族自治地方可以", "本条例", "制定变通规定", .direct⟩
theorem rule_2ae89507143a_53 (e : Evidence) :
    documented check_2ae89507143a_53 e = true ↔ e.sameVersion = true ∧ e.inScope check_2ae89507143a_53.matter = .yes ∧
      e.identified check_2ae89507143a_53.basis = .yes ∧ e.fits check_2ae89507143a_53.matter check_2ae89507143a_53.basis = .yes ∧
      condition check_2ae89507143a_53.mode e = true ∧ e.performed check_2ae89507143a_53.basis check_2ae89507143a_53.action = .yes :=
  documented_iff check_2ae89507143a_53 e
example : tests check_2ae89507143a_53 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文节选
第三十四条（节选）　航务海事管理机构依照本条例规定对船舶设计、制造和维修活动实施监督管理，依法查处违法从事船舶设计、制造和维修的行为。
转引依据与办理记录
-/
def check_034771c40f9d_34 : Rule :=
  ⟨"航务海事管理机构", "本条例规定", "对船舶设计、制造和维修活动实施监督管理，依法查处违法从事船舶设计、制造和维修的行为", .direct⟩
theorem rule_034771c40f9d_34 (e : Evidence) :
    documented check_034771c40f9d_34 e = true ↔ e.sameVersion = true ∧ e.inScope check_034771c40f9d_34.matter = .yes ∧
      e.identified check_034771c40f9d_34.basis = .yes ∧ e.fits check_034771c40f9d_34.matter check_034771c40f9d_34.basis = .yes ∧
      condition check_034771c40f9d_34.mode e = true ∧ e.performed check_034771c40f9d_34.basis check_034771c40f9d_34.action = .yes :=
  documented_iff check_034771c40f9d_34 e
example : tests check_034771c40f9d_34 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《四川省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128856ee83d4e
原文节选
第四十六条（节选）　违反本条例其他规定的，依照有关法律、法规规定处理。
转引依据与办理记录
-/
def check_5395ba9b949f_46 : Rule :=
  ⟨"违反本条例其他规定的，", "有关法律、法规规定", "处理", .direct⟩
theorem rule_5395ba9b949f_46 (e : Evidence) :
    documented check_5395ba9b949f_46 e = true ↔ e.sameVersion = true ∧ e.inScope check_5395ba9b949f_46.matter = .yes ∧
      e.identified check_5395ba9b949f_46.basis = .yes ∧ e.fits check_5395ba9b949f_46.matter check_5395ba9b949f_46.basis = .yes ∧
      condition check_5395ba9b949f_46.mode e = true ∧ e.performed check_5395ba9b949f_46.basis check_5395ba9b949f_46.action = .yes :=
  documented_iff check_5395ba9b949f_46 e
example : tests check_5395ba9b949f_46 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《四川省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ef5c5605a
原文节选
第二十七条（节选）　县级以上地方人民政府水行政主管部门及相关部门按照各自职责范围，负责本行政区域内河道采砂的现场监督管理，并依法查处河道采砂违法行为。
转引依据与办理记录
-/
def check_eed328498255_27 : Rule :=
  ⟨"县级以上地方人民政府水行政主管部门及相关部门", "各自职责范围", "负责本行政区域内河道采砂的现场监督管理，并依法查处河道采砂违法行为", .direct⟩
theorem rule_eed328498255_27 (e : Evidence) :
    documented check_eed328498255_27 e = true ↔ e.sameVersion = true ∧ e.inScope check_eed328498255_27.matter = .yes ∧
      e.identified check_eed328498255_27.basis = .yes ∧ e.fits check_eed328498255_27.matter check_eed328498255_27.basis = .yes ∧
      condition check_eed328498255_27.mode e = true ∧ e.performed check_eed328498255_27.basis check_eed328498255_27.action = .yes :=
  documented_iff check_eed328498255_27 e
example : tests check_eed328498255_27 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第六十五条（节选）　违反本条例规定的其他行为，依照《中华人民共和国老年人权益保障法》等有关法律、法规规定处理。
转引依据与办理记录
-/
def check_8a406e4094cf_65 : Rule :=
  ⟨"违反本条例规定的其他行为，", "《中华人民共和国老年人权益保障法》等有关法律、法规规定", "处理", .direct⟩
theorem rule_8a406e4094cf_65 (e : Evidence) :
    documented check_8a406e4094cf_65 e = true ↔ e.sameVersion = true ∧ e.inScope check_8a406e4094cf_65.matter = .yes ∧
      e.identified check_8a406e4094cf_65.basis = .yes ∧ e.fits check_8a406e4094cf_65.matter check_8a406e4094cf_65.basis = .yes ∧
      condition check_8a406e4094cf_65.mode e = true ∧ e.performed check_8a406e4094cf_65.basis check_8a406e4094cf_65.action = .yes :=
  documented_iff check_8a406e4094cf_65 e
example : tests check_8a406e4094cf_65 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《四川省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dab745ef4
原文节选
第二十九条（节选）　职工人数不足100人的企业、事业单位建立职工大会，并参照本条例执行。
参照依据与可比性记录
-/
def check_74559b725473_29 : Rule :=
  ⟨"职工人数不足100人的企业、事业单位建立职工大会，并", "本条例", "执行", .reference⟩
theorem rule_74559b725473_29 (e : Evidence) :
    documented check_74559b725473_29 e = true ↔ e.sameVersion = true ∧ e.inScope check_74559b725473_29.matter = .yes ∧
      e.identified check_74559b725473_29.basis = .yes ∧ e.fits check_74559b725473_29.matter check_74559b725473_29.basis = .yes ∧
      condition check_74559b725473_29.mode e = true ∧ e.performed check_74559b725473_29.basis check_74559b725473_29.action = .yes :=
  documented_iff check_74559b725473_29 e
example : tests check_74559b725473_29 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文节选
第六十九条（节选）　地震小区划，是指根据地震区划图及某一区域（场地）范围内的具体场地条件给出抗震设防要求的详细分布。
转引依据与办理记录
-/
def check_e6dde9287e30_69 : Rule :=
  ⟨"地震小区划，是指", "地震区划图及某一区域（场地）范围内的具体场地条件", "给出抗震设防要求的详细分布", .direct⟩
theorem rule_e6dde9287e30_69 (e : Evidence) :
    documented check_e6dde9287e30_69 e = true ↔ e.sameVersion = true ∧ e.inScope check_e6dde9287e30_69.matter = .yes ∧
      e.identified check_e6dde9287e30_69.basis = .yes ∧ e.fits check_e6dde9287e30_69.matter check_e6dde9287e30_69.basis = .yes ∧
      condition check_e6dde9287e30_69.mode e = true ∧ e.performed check_e6dde9287e30_69.basis check_e6dde9287e30_69.action = .yes :=
  documented_iff check_e6dde9287e30_69 e
example : tests check_e6dde9287e30_69 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《四川省预防控制狂犬病条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f41e17ebc
原文节选
第二十条（节选）　省人民政府可根据本条例制定实施办法。
转引依据与办理记录
-/
def check_875c5f4972a4_20 : Rule :=
  ⟨"省人民政府可", "本条例", "制定实施办法", .direct⟩
theorem rule_875c5f4972a4_20 (e : Evidence) :
    documented check_875c5f4972a4_20 e = true ↔ e.sameVersion = true ∧ e.inScope check_875c5f4972a4_20.matter = .yes ∧
      e.identified check_875c5f4972a4_20.basis = .yes ∧ e.fits check_875c5f4972a4_20.matter check_875c5f4972a4_20.basis = .yes ∧
      condition check_875c5f4972a4_20.mode e = true ∧ e.performed check_875c5f4972a4_20.basis check_875c5f4972a4_20.action = .yes :=
  documented_iff check_875c5f4972a4_20 e
example : tests check_875c5f4972a4_20 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文节选
第十一条（节选）　省高速公路规划的调整，按照前款规定的程序执行。
转引依据与办理记录
-/
def check_e5669cdbddaf_11 : Rule :=
  ⟨"省高速公路规划的调整，", "前款规定的程序", "执行", .direct⟩
theorem rule_e5669cdbddaf_11 (e : Evidence) :
    documented check_e5669cdbddaf_11 e = true ↔ e.sameVersion = true ∧ e.inScope check_e5669cdbddaf_11.matter = .yes ∧
      e.identified check_e5669cdbddaf_11.basis = .yes ∧ e.fits check_e5669cdbddaf_11.matter check_e5669cdbddaf_11.basis = .yes ∧
      condition check_e5669cdbddaf_11.mode e = true ∧ e.performed check_e5669cdbddaf_11.basis check_e5669cdbddaf_11.action = .yes :=
  documented_iff check_e5669cdbddaf_11 e
example : tests check_e5669cdbddaf_11 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
