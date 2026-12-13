import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《福建省人民代表大会常务委员会主任会议议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280469224607
原文节选
第三条（节选）　主任会议由常务委员会主任召集并主持，也可委托一位副主任召集并主持。
明列经办方与办理记录
-/
def check_08620a7be872_3 : Rule :=
  ⟨"主任会议", "常务委员会主任", .listed, "召集并主持，也可委托一位副主任召集并主持"⟩
theorem rule_08620a7be872_3 (e : Evidence) :
    recorded check_08620a7be872_3 e = true ↔ e.inScope check_08620a7be872_3.context = true ∧
      e.sameMatter = true ∧ required check_08620a7be872_3 e :=
  recorded_iff check_08620a7be872_3 e
example : tests check_08620a7be872_3 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《福建省人民代表大会常务委员会主任会议议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280469224607
原文节选
第十条（节选）　主任会议的会务工作由常务委员会办公厅负责，指定专人作会议记录，并编印会议纪要。
明列经办方与办理记录
-/
def check_08620a7be872_10 : Rule :=
  ⟨"主任会议的会务工作", "常务委员会办公厅", .listed, "负责，指定专人作会议记录，并编印会议纪要"⟩
theorem rule_08620a7be872_10 (e : Evidence) :
    recorded check_08620a7be872_10 e = true ↔ e.inScope check_08620a7be872_10.context = true ∧
      e.sameMatter = true ∧ required check_08620a7be872_10 e :=
  recorded_iff check_08620a7be872_10 e
example : tests check_08620a7be872_10 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第六十五条（节选）　省人民代表大会选举的常务委员会主任、副主任、秘书长、委员，省人民政府省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长，通过的专门委员会成员，本省选出的全国人民代表大会代表，由主席团发布省人民代表大会公告予以公布。
明列经办方与办理记录
-/
def check_5c39907991c8_65 : Rule :=
  ⟨"省人民代表大会选举的常务委员会主任、副主任、秘书长、委员，省人民政府省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长，通过的专门委员会成员，本省选出的全国人民代表大会代表，", "主席团", .listed, "发布省人民代表大会公告予以公布"⟩
theorem rule_5c39907991c8_65 (e : Evidence) :
    recorded check_5c39907991c8_65 e = true ↔ e.inScope check_5c39907991c8_65.context = true ∧
      e.sameMatter = true ∧ required check_5c39907991c8_65 e :=
  recorded_iff check_5c39907991c8_65 e
example : tests check_5c39907991c8_65 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《福建省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f979e73a34
原文节选
第二十七条（节选）　车辆超过轴载质量擅自上路行驶的，由县级以上人民政府交通主管部门责令承运人按指定地点自行卸去超过的部分物品。
明列经办方与办理记录
-/
def check_aafcd7199ffd_27 : Rule :=
  ⟨"车辆超过轴载质量擅自上路行驶的，", "县级以上人民政府交通主管部门", .listed, "责令承运人按指定地点自行卸去超过的部分物品"⟩
theorem rule_aafcd7199ffd_27 (e : Evidence) :
    recorded check_aafcd7199ffd_27 e = true ↔ e.inScope check_aafcd7199ffd_27.context = true ∧
      e.sameMatter = true ∧ required check_aafcd7199ffd_27 e :=
  recorded_iff check_aafcd7199ffd_27 e
example : tests check_aafcd7199ffd_27 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《福建省农业投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841d5240155
原文节选
第八条（节选）　乡、民族乡、镇人民政府应当根据当地农业在国民经济中的比重，提出农业资金的投入比例，由乡、民族乡、镇人民代表大会决定。
明列经办方与办理记录
-/
def check_f9c95c2d7e41_8 : Rule :=
  ⟨"乡、民族乡、镇人民政府应当根据当地农业在国民经济中的比重，提出农业资金的投入比例，", "乡、民族乡、镇人民代表大会", .listed, "决定"⟩
theorem rule_f9c95c2d7e41_8 (e : Evidence) :
    recorded check_f9c95c2d7e41_8 e = true ↔ e.inScope check_f9c95c2d7e41_8.context = true ∧
      e.sameMatter = true ∧ required check_f9c95c2d7e41_8 e :=
  recorded_iff check_f9c95c2d7e41_8 e
example : tests check_f9c95c2d7e41_8 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《福建省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e510abc6610
原文节选
第三十四条（节选）　本省重点保护的渔业资源品种及其可捕标准，禁止使用或者限制使用的渔具和捕捞方法，以及最小网目尺寸，除国家规定外，由省人民政府渔业行政主管部门制定并向社会公布。
明列经办方与办理记录
-/
def check_8324ad2d5752_34 : Rule :=
  ⟨"本省重点保护的渔业资源品种及其可捕标准，禁止使用或者限制使用的渔具和捕捞方法，以及最小网目尺寸，除国家规定外，", "省人民政府渔业行政主管部门", .listed, "制定并向社会公布"⟩
theorem rule_8324ad2d5752_34 (e : Evidence) :
    recorded check_8324ad2d5752_34 e = true ↔ e.inScope check_8324ad2d5752_34.context = true ∧
      e.sameMatter = true ∧ required check_8324ad2d5752_34 e :=
  recorded_iff check_8324ad2d5752_34 e
example : tests check_8324ad2d5752_34 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《福建省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed530ca793849
原文节选
第三十八条（节选）　居民选举委员会成员及选举工作人员违反法律、法规和扰乱、破坏选举工作的，经街道指导组确认后，其职务自行终止，由居民选举委员会公布。
明列经办方与办理记录
-/
def check_0e1c11fbaba7_38 : Rule :=
  ⟨"居民选举委员会成员及选举工作人员违反法律、法规和扰乱、破坏选举工作的，经街道指导组确认后，其职务自行终止，", "居民选举委员会", .listed, "公布"⟩
theorem rule_0e1c11fbaba7_38 (e : Evidence) :
    recorded check_0e1c11fbaba7_38 e = true ↔ e.inScope check_0e1c11fbaba7_38.context = true ∧
      e.sameMatter = true ∧ required check_0e1c11fbaba7_38 e :=
  recorded_iff check_0e1c11fbaba7_38 e
example : tests check_0e1c11fbaba7_38 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《福建省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9ded7400047
原文节选
第三十三条（节选）　村民选举委员会成员及选举工作人员违反法律、法规和扰乱、破坏选举工作的，经乡、民族乡、镇的村民委员会选举指导组确认后，其职务自行终止，由村民选举委员会公布。
明列经办方与办理记录
-/
def check_ef70b5ebcc81_33 : Rule :=
  ⟨"村民选举委员会成员及选举工作人员违反法律、法规和扰乱、破坏选举工作的，经乡、民族乡、镇的村民委员会选举指导组确认后，其职务自行终止，", "村民选举委员会", .listed, "公布"⟩
theorem rule_ef70b5ebcc81_33 (e : Evidence) :
    recorded check_ef70b5ebcc81_33 e = true ↔ e.inScope check_ef70b5ebcc81_33.context = true ∧
      e.sameMatter = true ∧ required check_ef70b5ebcc81_33 e :=
  recorded_iff check_ef70b5ebcc81_33 e
example : tests check_ef70b5ebcc81_33 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《福建省村镇建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b7fe1919
原文节选
第十七条（节选）　然后，由乡（镇）人民政府发给建设许可证。
明列经办方与办理记录
-/
def check_75a7ddc08d4e_17 : Rule :=
  ⟨"然后，", "乡（镇）人民政府", .listed, "发给建设许可证"⟩
theorem rule_75a7ddc08d4e_17 (e : Evidence) :
    recorded check_75a7ddc08d4e_17 e = true ↔ e.inScope check_75a7ddc08d4e_17.context = true ∧
      e.sameMatter = true ∧ required check_75a7ddc08d4e_17 e :=
  recorded_iff check_75a7ddc08d4e_17 e
example : tests check_75a7ddc08d4e_17 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《福建省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460e1fb01f7b
原文节选
第二十九条（节选）　探矿权、采矿权的转让应由转让人与受让人签订转让合同，并报原颁发勘查许可证、采矿许可证的地质矿产主管部门批准。
明列经办方与办理记录
-/
def check_db10386e0afb_29 : Rule :=
  ⟨"探矿权、采矿权的转让应", "转让人与受让人", .listed, "签订转让合同，并报原颁发勘查许可证、采矿许可证的地质矿产主管部门批准"⟩
theorem rule_db10386e0afb_29 (e : Evidence) :
    recorded check_db10386e0afb_29 e = true ↔ e.inScope check_db10386e0afb_29.context = true ∧
      e.sameMatter = true ∧ required check_db10386e0afb_29 e :=
  recorded_iff check_db10386e0afb_29 e
example : tests check_db10386e0afb_29 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
