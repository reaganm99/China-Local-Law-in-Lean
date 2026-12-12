import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《山西省企业投资项目承诺制规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b6f2f8bb011f
原文节选
第二十七条（节选）　企业在项目建设过程中未履行承诺事项的，由有关主管部门责令限期改正；
限期指令核对
-/
def check_b55ef44ffe1b_27 : Rule := ⟨"企业在项目建设过程中未履行承诺事项的", "有关主管部门", "", .deadline, "改正"⟩
theorem rule_b55ef44ffe1b_27 (e : Evidence) :
    review check_b55ef44ffe1b_27 e = .matched ↔ matched check_b55ef44ffe1b_27 e :=
  matched_iff check_b55ef44ffe1b_27 e
example : tests check_b55ef44ffe1b_27 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《山西省供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e814e6586141e
原文节选
第四十六条（节选）　违反本条例规定，供热单位拒绝接收已验收、整改合格的共有供热设施的，由供热主管部门责令限期改正；
限期指令核对
-/
def check_e238e6cd1021_46 : Rule := ⟨"违反本条例规定，供热单位拒绝接收已验收、整改合格的共有供热设施的", "供热主管部门", "", .deadline, "改正"⟩
theorem rule_e238e6cd1021_46 (e : Evidence) :
    review check_e238e6cd1021_46 e = .matched ↔ matched check_e238e6cd1021_46 e :=
  matched_iff check_e238e6cd1021_46 e
example : tests check_e238e6cd1021_46 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《山西省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4da6fdb73659
原文节选
第二十九条（节选）　违反本条例规定，干扰外来投资者正常生产经营活动的，由相关主管部门责令改正，
责令事项核对
-/
def check_830139da6ce9_29 : Rule := ⟨"违反本条例规定，干扰外来投资者正常生产经营活动的", "相关主管部门", "", .unmarked, "改正"⟩
theorem rule_830139da6ce9_29 (e : Evidence) :
    review check_830139da6ce9_29 e = .matched ↔ matched check_830139da6ce9_29 e :=
  matched_iff check_830139da6ce9_29 e
example : tests check_830139da6ce9_29 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《山西省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4da6fdb73659
原文节选
第三十条（节选）　供水、供电、供热、供气、排水与污水处理、通信、邮政等公共服务机构违反本条例规定，损害外来投资者合法权益的，由相关主管部门责令改正，
责令事项核对
-/
def check_830139da6ce9_30 : Rule := ⟨"供水、供电、供热、供气、排水与污水处理、通信、邮政等公共服务机构违反本条例规定，损害外来投资者合法权益的", "相关主管部门", "", .unmarked, "改正"⟩
theorem rule_830139da6ce9_30 (e : Evidence) :
    review check_830139da6ce9_30 e = .matched ↔ matched check_830139da6ce9_30 e :=
  matched_iff check_830139da6ce9_30 e
example : tests check_830139da6ce9_30 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《山西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878fe413670
原文节选
第四十七条（节选）　违反本办法第三十六条、第三十七条规定，未提供优待服务的，由主管部门责令改正；
责令事项核对
-/
def check_d192356ce639_47 : Rule := ⟨"违反本办法第三十六条、第三十七条规定，未提供优待服务的", "主管部门", "", .unmarked, "改正"⟩
theorem rule_d192356ce639_47 (e : Evidence) :
    review check_d192356ce639_47 e = .matched ↔ matched check_d192356ce639_47 e :=
  matched_iff check_d192356ce639_47 e
example : tests check_d192356ce639_47 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《山西省平遥古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ad82b6ef50de6
原文节选
第四十五条（节选）　违反本条例第十三条、第十五条第一项规定的，由县人民政府城乡规划主管部门责令停止建设；
责令事项核对
-/
def check_5b7b12dccc7e_45 : Rule := ⟨"违反本条例第十三条、第十五条第一项规定的", "县人民政府城乡规划主管部门", "", .unmarked, "停止建设"⟩
theorem rule_5b7b12dccc7e_45 (e : Evidence) :
    review check_5b7b12dccc7e_45 e = .matched ↔ matched check_5b7b12dccc7e_45 e :=
  matched_iff check_5b7b12dccc7e_45 e
example : tests check_5b7b12dccc7e_45 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《山西省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128038bf44538
原文节选
第五十九条（节选）　违反本条例第四十六条第三款规定的，由旅游管理部门责令限期改正，
限期指令核对
-/
def check_d1eefdaebe9d_59 : Rule := ⟨"违反本条例第四十六条第三款规定的", "旅游管理部门", "", .deadline, "改正"⟩
theorem rule_d1eefdaebe9d_59 (e : Evidence) :
    review check_d1eefdaebe9d_59 e = .matched ↔ matched check_d1eefdaebe9d_59 e :=
  matched_iff check_d1eefdaebe9d_59 e
example : tests check_d1eefdaebe9d_59 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《山西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a70084bf2402
原文节选
第四十二条（节选）　社会团体、企业制定的标准不符合本条例第七条、第九条第一款规定的，由县级以上人民政府标准化行政主管部门责令限期改正；
限期指令核对
-/
def check_53ed42c2849c_42 : Rule := ⟨"社会团体、企业制定的标准不符合本条例第七条、第九条第一款规定的", "县级以上人民政府标准化行政主管部门", "", .deadline, "改正"⟩
theorem rule_53ed42c2849c_42 (e : Evidence) :
    review check_53ed42c2849c_42 e = .matched ↔ matched check_53ed42c2849c_42 e :=
  matched_iff check_53ed42c2849c_42 e
example : tests check_53ed42c2849c_42 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《山西省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192754e351244ae
原文节选
第五十二条（节选）　违反本条例规定，利用水域从事旅游开发不符合水功能区划要求的，由县级以上人民政府水行政主管部门责令停止违法行为，
责令事项核对
-/
def check_1afa8a0a96d5_52 : Rule := ⟨"违反本条例规定，利用水域从事旅游开发不符合水功能区划要求的", "县级以上人民政府水行政主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_1afa8a0a96d5_52 (e : Evidence) :
    review check_1afa8a0a96d5_52 e = .matched ↔ matched check_1afa8a0a96d5_52 e :=
  matched_iff check_1afa8a0a96d5_52 e
example : tests check_1afa8a0a96d5_52 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《山西省永久性生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017d0295123957e9
原文节选
第四十条（节选）　违反本条例规定，在永久性生态公益林范围内进行开垦、采土、采石、采砂等活动，造成林木毁坏的，由县级以上人民政府林业主管部门责令停止违法行为，
责令事项核对
-/
def check_52ff6c746df4_40 : Rule := ⟨"违反本条例规定，在永久性生态公益林范围内进行开垦、采土、采石、采砂等活动，造成林木毁坏的", "县级以上人民政府林业主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_52ff6c746df4_40 (e : Evidence) :
    review check_52ff6c746df4_40 e = .matched ↔ matched check_52ff6c746df4_40 e :=
  matched_iff check_52ff6c746df4_40 e
example : tests check_52ff6c746df4_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《山西省汾河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829a7096c83
原文节选
第四十八条（节选）　违反本条例规定，占用天然草甸或者变更天然草甸用途的，由县级以上人民政府有关部门责令停止违法行为，
责令事项核对
-/
def check_900383ee45fc_48 : Rule := ⟨"违反本条例规定，占用天然草甸或者变更天然草甸用途的", "县级以上人民政府有关部门", "", .unmarked, "停止违法行为"⟩
theorem rule_900383ee45fc_48 (e : Evidence) :
    review check_900383ee45fc_48 e = .matched ↔ matched check_900383ee45fc_48 e :=
  matched_iff check_900383ee45fc_48 e
example : tests check_900383ee45fc_48 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《山西省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e34db5224e
原文节选
第三十一条（节选）　违反本条例第十四条第一款规定的，由县级以上地方人民政府责令限期改正；
限期指令核对
-/
def check_4992678c1e0e_31 : Rule := ⟨"违反本条例第十四条第一款规定的", "县级以上地方人民政府", "", .deadline, "改正"⟩
theorem rule_4992678c1e0e_31 (e : Evidence) :
    review check_4992678c1e0e_31 e = .matched ↔ matched check_4992678c1e0e_31 e :=
  matched_iff check_4992678c1e0e_31 e
example : tests check_4992678c1e0e_31 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《山西省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e34db5224e
原文节选
第三十四条（节选）　违反本条例第二十八条规定，严重影响电力设施安全的，由电力管理部门责令改正；
责令事项核对
-/
def check_4992678c1e0e_34 : Rule := ⟨"违反本条例第二十八条规定，严重影响电力设施安全的", "电力管理部门", "", .unmarked, "改正"⟩
theorem rule_4992678c1e0e_34 (e : Evidence) :
    review check_4992678c1e0e_34 e = .matched ↔ matched check_4992678c1e0e_34 e :=
  matched_iff check_4992678c1e0e_34 e
example : tests check_4992678c1e0e_34 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《山西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815006955aa
原文节选
第三十九条（节选）　违反本条例规定，采用破坏性开采方法开采矿产资源的，由省地质矿产主管部门责令立即改正，
立即指令核对
-/
def check_d758c040305c_39 : Rule := ⟨"违反本条例规定，采用破坏性开采方法开采矿产资源的", "省地质矿产主管部门", "", .immediate, "改正"⟩
theorem rule_d758c040305c_39 (e : Evidence) :
    review check_d758c040305c_39 e = .matched ↔ matched check_d758c040305c_39 e :=
  matched_iff check_d758c040305c_39 e
example : tests check_d758c040305c_39 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .timingGap, .matched, .timingGap, .pending] := by rfl

/- 《山西省禁牧轮牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860fca3f835863
原文节选
第二十一条（节选）　违反本条例第十一条规定，超载放牧或者在禁止放牧的区域放牧的，由县级人民政府林业草原主管部门责令改正，
责令事项核对
-/
def check_7b8bf3112d48_21 : Rule := ⟨"违反本条例第十一条规定，超载放牧或者在禁止放牧的区域放牧的", "县级人民政府林业草原主管部门", "", .unmarked, "改正"⟩
theorem rule_7b8bf3112d48_21 (e : Evidence) :
    review check_7b8bf3112d48_21 e = .matched ↔ matched check_7b8bf3112d48_21 e :=
  matched_iff check_7b8bf3112d48_21 e
example : tests check_7b8bf3112d48_21 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《山西省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f64656b14fb4
原文节选
第四十一条（节选）　违反本条例规定，建设单位对不符合绿色建筑建设指标要求的民用建筑项目出具竣工验收合格报告的，由县级以上人民政府住房和城乡建设主管部门责令改正，
责令事项核对
-/
def check_604cbc00275b_41 : Rule := ⟨"违反本条例规定，建设单位对不符合绿色建筑建设指标要求的民用建筑项目出具竣工验收合格报告的", "县级以上人民政府住房和城乡建设主管部门", "", .unmarked, "改正"⟩
theorem rule_604cbc00275b_41 (e : Evidence) :
    review check_604cbc00275b_41 e = .matched ↔ matched check_604cbc00275b_41 e :=
  matched_iff check_604cbc00275b_41 e
example : tests check_604cbc00275b_41 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《山西省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f64656b14fb4
原文节选
第四十三条（节选）　违反本条例规定，施工单位未按照绿色建筑建设指标和施工图设计文件进行施工的，由县级以上人民政府住房和城乡建设主管部门责令改正，
责令事项核对
-/
def check_604cbc00275b_43 : Rule := ⟨"违反本条例规定，施工单位未按照绿色建筑建设指标和施工图设计文件进行施工的", "县级以上人民政府住房和城乡建设主管部门", "", .unmarked, "改正"⟩
theorem rule_604cbc00275b_43 (e : Evidence) :
    review check_604cbc00275b_43 e = .matched ↔ matched check_604cbc00275b_43 e :=
  matched_iff check_604cbc00275b_43 e
example : tests check_604cbc00275b_43 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
