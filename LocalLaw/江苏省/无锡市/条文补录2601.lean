import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《无锡市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdc7180dcb
原文节选
第四十三条（节选）　对违反本条例第十九条规定，侵犯协商代表权益的，由人力资源和社会保障行政部门依法责令改正；
责令事项核对
-/
def check_6678eb062d16_43 : Rule := ⟨"对违反本条例第十九条规定，侵犯协商代表权益的", "人力资源和社会保障行政部门", "依法", .unmarked, "改正"⟩
theorem rule_6678eb062d16_43 (e : Evidence) :
    review check_6678eb062d16_43 e = .matched ↔ matched check_6678eb062d16_43 e :=
  matched_iff check_6678eb062d16_43 e
example : tests check_6678eb062d16_43 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
原文节选
第五十五条（节选）　违反本条例第四十四条第一款规定，地名标志制作的样式、规格不符合国家标准的，由地名主管部门责令限期改正。
限期指令核对
-/
def check_38bfce2b8504_55 : Rule := ⟨"违反本条例第四十四条第一款规定，地名标志制作的样式、规格不符合国家标准的", "地名主管部门", "", .deadline, "改正"⟩
theorem rule_38bfce2b8504_55 (e : Evidence) :
    review check_38bfce2b8504_55 e = .matched ↔ matched check_38bfce2b8504_55 e :=
  matched_iff check_38bfce2b8504_55 e
example : tests check_38bfce2b8504_55 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《无锡市大运河梁溪河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657e030176671
原文节选
第四十七条（节选）　违反本条例第三十二条第十项规定，违反规定停泊船舶的，由交通运输主管部门责令改正；
责令事项核对
-/
def check_411d801f030f_47 : Rule := ⟨"违反本条例第三十二条第十项规定，违反规定停泊船舶的", "交通运输主管部门", "", .unmarked, "改正"⟩
theorem rule_411d801f030f_47 (e : Evidence) :
    review check_411d801f030f_47 e = .matched ↔ matched check_411d801f030f_47 e :=
  matched_iff check_411d801f030f_47 e
example : tests check_411d801f030f_47 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《无锡市大运河梁溪河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657e030176671
原文节选
第四十八条（节选）　违反本条例第三十二条第十一项规定，非机动车未按照指定地点停放，影响市容的，由城市管理部门责令改正。
责令事项核对
-/
def check_411d801f030f_48 : Rule := ⟨"违反本条例第三十二条第十一项规定，非机动车未按照指定地点停放，影响市容的", "城市管理部门", "", .unmarked, "改正"⟩
theorem rule_411d801f030f_48 (e : Evidence) :
    review check_411d801f030f_48 e = .matched ↔ matched check_411d801f030f_48 e :=
  matched_iff check_411d801f030f_48 e
example : tests check_411d801f030f_48 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《无锡市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805f487d0ec7
原文节选
第四十五条（节选）　违反本条例第十三条第二款的规定，建设项目完工后，排水设施未经验收或者验收不合格投入生产或者使用的，由排水行政主管部门责令改正，
责令事项核对
-/
def check_949201351e5f_45 : Rule := ⟨"违反本条例第十三条第二款的规定，建设项目完工后，排水设施未经验收或者验收不合格投入生产或者使用的", "排水行政主管部门", "", .unmarked, "改正"⟩
theorem rule_949201351e5f_45 (e : Evidence) :
    review check_949201351e5f_45 e = .matched ↔ matched check_949201351e5f_45 e :=
  matched_iff check_949201351e5f_45 e
example : tests check_949201351e5f_45 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《无锡市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873a8d3eab
原文节选
第三十五条（节选）　违反本条例第十九条、第二十九条第一款规定，将职务活动中形成的应当归档的档案据为己有、拒绝归档和移交，或者未按照规定开放档案提供查阅服务的，由档案行政管理部门责令限期改正；
限期指令核对
-/
def check_494774c1e335_35 : Rule := ⟨"违反本条例第十九条、第二十九条第一款规定，将职务活动中形成的应当归档的档案据为己有、拒绝归档和移交，或者未按照规定开放档案提供查阅服务的", "档案行政管理部门", "", .deadline, "改正"⟩
theorem rule_494774c1e335_35 (e : Evidence) :
    review check_494774c1e335_35 e = .matched ↔ matched check_494774c1e335_35 e :=
  matched_iff check_494774c1e335_35 e
example : tests check_494774c1e335_35 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《无锡市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873a8d3eab
原文节选
第三十六条（节选）　违反本条例第二十七条规定，未按照规定提供政府信息的，由监察机关、上一级行政机关责令改正；
责令事项核对
-/
def check_494774c1e335_36 : Rule := ⟨"违反本条例第二十七条规定，未按照规定提供政府信息的", "监察机关、上一级行政机关", "", .unmarked, "改正"⟩
theorem rule_494774c1e335_36 (e : Evidence) :
    review check_494774c1e335_36 e = .matched ↔ matched check_494774c1e335_36 e :=
  matched_iff check_494774c1e335_36 e
example : tests check_494774c1e335_36 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《无锡市残疾人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daa2211985
原文节选
第五十九条（节选）　违反本条例规定，医疗机构未将筛查出的残疾新生儿情况及时报送所在地卫生计生部门的，由卫生计生部门责令改正。
责令事项核对
-/
def check_cd04728146cd_59 : Rule := ⟨"违反本条例规定，医疗机构未将筛查出的残疾新生儿情况及时报送所在地卫生计生部门的", "卫生计生部门", "", .unmarked, "改正"⟩
theorem rule_cd04728146cd_59 (e : Evidence) :
    review check_cd04728146cd_59 e = .matched ↔ matched check_cd04728146cd_59 e :=
  matched_iff check_cd04728146cd_59 e
example : tests check_cd04728146cd_59 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《无锡市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a
原文节选
第五十一条（节选）　违反本条例第三十二条第二项、第三项规定，乱扔垃圾、倾倒污水、擅自采摘花果、刻划或者折损树木的，由有关部门责令改正，
责令事项核对
-/
def check_11af47361a40_51 : Rule := ⟨"违反本条例第三十二条第二项、第三项规定，乱扔垃圾、倾倒污水、擅自采摘花果、刻划或者折损树木的", "有关部门", "", .unmarked, "改正"⟩
theorem rule_11af47361a40_51 (e : Evidence) :
    review check_11af47361a40_51 e = .matched ↔ matched check_11af47361a40_51 e :=
  matched_iff check_11af47361a40_51 e
example : tests check_11af47361a40_51 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《无锡市社会医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d551a2d25be2
原文节选
第三十四条（节选）　违反本条例第十六条第一款规定，社会医疗机构发布虚假医疗广告的，由卫生健康、市场监管部门责令改正，
责令事项核对
-/
def check_ae5cdf40cfd9_34 : Rule := ⟨"违反本条例第十六条第一款规定，社会医疗机构发布虚假医疗广告的", "卫生健康、市场监管部门", "", .unmarked, "改正"⟩
theorem rule_ae5cdf40cfd9_34 (e : Evidence) :
    review check_ae5cdf40cfd9_34 e = .matched ↔ matched check_ae5cdf40cfd9_34 e :=
  matched_iff check_ae5cdf40cfd9_34 e
example : tests check_ae5cdf40cfd9_34 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
