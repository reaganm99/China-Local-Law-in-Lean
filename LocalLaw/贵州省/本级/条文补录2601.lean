import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《贵州省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce9c300e8a
原文节选
第三十四条（节选）　企业对依法履行职责的职工代表大会代表、职工董事、职工监事和工会工作人员无正当理由调动工作岗位、降低薪酬、解除劳动合同，进行打击报复的，由劳动行政部门责令改正；
责令事项核对
-/
def check_4217b32fbe9f_34 : Rule := ⟨"企业对依法履行职责的职工代表大会代表、职工董事、职工监事和工会工作人员无正当理由调动工作岗位、降低薪酬、解除劳动合同，进行打击报复的", "劳动行政部门", "", .unmarked, "改正"⟩
theorem rule_4217b32fbe9f_34 (e : Evidence) :
    review check_4217b32fbe9f_34 e = .matched ↔ matched check_4217b32fbe9f_34 e :=
  matched_iff check_4217b32fbe9f_34 e
example : tests check_4217b32fbe9f_34 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《贵州省优秀民族文化传承发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b695f6f65a04
原文节选
第四十八条（节选）　违反本条例第十三条第二款规定的，由乡镇人民政府、街道办事处责令限期改正；
限期指令核对
-/
def check_e4d9db9a20ae_48 : Rule := ⟨"违反本条例第十三条第二款规定的", "乡镇人民政府、街道办事处", "", .deadline, "改正"⟩
theorem rule_e4d9db9a20ae_48 (e : Evidence) :
    review check_e4d9db9a20ae_48 e = .matched ↔ matched check_e4d9db9a20ae_48 e :=
  matched_iff check_e4d9db9a20ae_48 e
example : tests check_e4d9db9a20ae_48 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《贵州省促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4715c054a
原文节选
第三十五条（节选）　违反本条例第十一条第二款、第二十一条第四款、第三十一条第三款规定，尚不构成犯罪的，由县级以上人民政府民族宗教事务部门责令改正，
责令事项核对
-/
def check_35fdb7b54d77_35 : Rule := ⟨"违反本条例第十一条第二款、第二十一条第四款、第三十一条第三款规定，尚不构成犯罪的", "县级以上人民政府民族宗教事务部门", "", .unmarked, "改正"⟩
theorem rule_35fdb7b54d77_35 (e : Evidence) :
    review check_35fdb7b54d77_35 e = .matched ↔ matched check_35fdb7b54d77_35 e :=
  matched_iff check_35fdb7b54d77_35 e
example : tests check_35fdb7b54d77_35 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《贵州省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c0fc856e58f4
原文节选
第五十四条（节选）　违反本条例规定，新建、改建、扩建居民住宅区、移民搬迁安置点，未按照规定规划和建设配套公共文化设施的，由有关主管部门责令限期改正；
限期指令核对
-/
def check_9e8339ab0789_54 : Rule := ⟨"违反本条例规定，新建、改建、扩建居民住宅区、移民搬迁安置点，未按照规定规划和建设配套公共文化设施的", "有关主管部门", "", .deadline, "改正"⟩
theorem rule_9e8339ab0789_54 (e : Evidence) :
    review check_9e8339ab0789_54 e = .matched ↔ matched check_9e8339ab0789_54 e :=
  matched_iff check_9e8339ab0789_54 e
example : tests check_9e8339ab0789_54 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《贵州省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b329dd15761e
原文节选
第五十九条（节选）　违反本条例第十九条第一款规定，对应当登记未经登记的农作物品种进行推广，或者以登记品种的名义进行销售的，由县级以上人民政府农业农村主管部门责令停止违法行为，
责令事项核对
-/
def check_b2202d0dd9e2_59 : Rule := ⟨"违反本条例第十九条第一款规定，对应当登记未经登记的农作物品种进行推广，或者以登记品种的名义进行销售的", "县级以上人民政府农业农村主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_b2202d0dd9e2_59 (e : Evidence) :
    review check_b2202d0dd9e2_59 e = .matched ↔ matched check_b2202d0dd9e2_59 e :=
  matched_iff check_b2202d0dd9e2_59 e
example : tests check_b2202d0dd9e2_59 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《贵州省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf6b9a984ffd
原文节选
第二十九条（节选）　违反本条例第十条规定，在禁止开垦区内进行开垦的，由有关部门依法责令停止违法行为，
责令事项核对
-/
def check_02ae5f3ccc9d_29 : Rule := ⟨"违反本条例第十条规定，在禁止开垦区内进行开垦的", "有关部门", "依法", .unmarked, "停止违法行为"⟩
theorem rule_02ae5f3ccc9d_29 (e : Evidence) :
    review check_02ae5f3ccc9d_29 e = .matched ↔ matched check_02ae5f3ccc9d_29 e :=
  matched_iff check_02ae5f3ccc9d_29 e
example : tests check_02ae5f3ccc9d_29 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第八十六条（节选）　违反本条例第五十三条第一款规定的，由上一级人民政府责令限期改正；
限期指令核对
-/
def check_fbfe4831ebdb_86 : Rule := ⟨"违反本条例第五十三条第一款规定的", "上一级人民政府", "", .deadline, "改正"⟩
theorem rule_fbfe4831ebdb_86 (e : Evidence) :
    review check_fbfe4831ebdb_86 e = .matched ↔ matched check_fbfe4831ebdb_86 e :=
  matched_iff check_fbfe4831ebdb_86 e
example : tests check_fbfe4831ebdb_86 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《贵州省安顺屯堡文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c18c54cb9
原文节选
第四十二条（节选）　违反本条例第二十条、第三十四条规定的，由安顺屯堡所在地县级以上人民政府有关行政管理部门责令改正，
责令事项核对
-/
def check_f0a9db752601_42 : Rule := ⟨"违反本条例第二十条、第三十四条规定的", "安顺屯堡所在地县级以上人民政府有关行政管理部门", "", .unmarked, "改正"⟩
theorem rule_f0a9db752601_42 (e : Evidence) :
    review check_f0a9db752601_42 e = .matched ↔ matched check_f0a9db752601_42 e :=
  matched_iff check_f0a9db752601_42 e
example : tests check_f0a9db752601_42 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第七十条（节选）　住房城乡建设主管部门或者其他有关部门及其工作人员违反本条例第六条规定的，由有关行政机关责令改正，
责令事项核对
-/
def check_314e16b7b217_70 : Rule := ⟨"住房城乡建设主管部门或者其他有关部门及其工作人员违反本条例第六条规定的", "有关行政机关", "", .unmarked, "改正"⟩
theorem rule_314e16b7b217_70 (e : Evidence) :
    review check_314e16b7b217_70 e = .matched ↔ matched check_314e16b7b217_70 e :=
  matched_iff check_314e16b7b217_70 e
example : tests check_314e16b7b217_70 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《贵州省新型墙体材料促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efe488fdd470d
原文节选
第二十一条（节选）　违反本条例第九条第一款和第二款规定，建设单位未采用新型墙体材料的，由县级以上人民政府住房和城乡建设行政主管部门责令改正，
责令事项核对
-/
def check_4a6f1fae5f98_21 : Rule := ⟨"违反本条例第九条第一款和第二款规定，建设单位未采用新型墙体材料的", "县级以上人民政府住房和城乡建设行政主管部门", "", .unmarked, "改正"⟩
theorem rule_4a6f1fae5f98_21 (e : Evidence) :
    review check_4a6f1fae5f98_21 e = .matched ↔ matched check_4a6f1fae5f98_21 e :=
  matched_iff check_4a6f1fae5f98_21 e
example : tests check_4a6f1fae5f98_21 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《贵州省新型墙体材料促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efe488fdd470d
原文节选
第二十三条（节选）　违反本条例规定，在国务院或者省人民政府规定禁止生产、销售、使用粘土砖的期限或者区域内生产、销售或者使用粘土砖的，由县级以上人民政府指定的部门责令限期改正；
限期指令核对
-/
def check_4a6f1fae5f98_23 : Rule := ⟨"违反本条例规定，在国务院或者省人民政府规定禁止生产、销售、使用粘土砖的期限或者区域内生产、销售或者使用粘土砖的", "县级以上人民政府指定的部门", "", .deadline, "改正"⟩
theorem rule_4a6f1fae5f98_23 (e : Evidence) :
    review check_4a6f1fae5f98_23 e = .matched ↔ matched check_4a6f1fae5f98_23 e :=
  matched_iff check_4a6f1fae5f98_23 e
example : tests check_4a6f1fae5f98_23 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《贵州省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d103cd0571
原文节选
第二十五条（节选）　违反本条例规定，进行开垦、采石、采砂、采土或者其他活动，造成林木毁坏的，由县级以上人民政府林业主管部门责令停止违法行为，
责令事项核对
-/
def check_b2061f3dfb25_25 : Rule := ⟨"违反本条例规定，进行开垦、采石、采砂、采土或者其他活动，造成林木毁坏的", "县级以上人民政府林业主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_b2061f3dfb25_25 (e : Evidence) :
    review check_b2061f3dfb25_25 e = .matched ↔ matched check_b2061f3dfb25_25 e :=
  matched_iff check_b2061f3dfb25_25 e
example : tests check_b2061f3dfb25_25 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《贵州省森林林木林地流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad737734f79
原文节选
第二十七条（节选）　违反本条例规定，受让方在林地使用过程中改变林地用途或者破坏林地的，或者改变生态公益林性质的，由县级以上人民政府林业主管部门责令停止违法行为，
责令事项核对
-/
def check_99079c04de67_27 : Rule := ⟨"违反本条例规定，受让方在林地使用过程中改变林地用途或者破坏林地的，或者改变生态公益林性质的", "县级以上人民政府林业主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_99079c04de67_27 (e : Evidence) :
    review check_99079c04de67_27 e = .matched ↔ matched check_99079c04de67_27 e :=
  matched_iff check_99079c04de67_27 e
example : tests check_99079c04de67_27 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《贵州省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe9429f2edf
原文节选
第四十八条（节选）　违反本条例第十五条第一款规定，施工单位未按照经审查合格的施工图设计文件组织施工的，由县级以上人民政府住房和城乡建设行政主管部门责令限期改正；
限期指令核对
-/
def check_0149c14be79d_48 : Rule := ⟨"违反本条例第十五条第一款规定，施工单位未按照经审查合格的施工图设计文件组织施工的", "县级以上人民政府住房和城乡建设行政主管部门", "", .deadline, "改正"⟩
theorem rule_0149c14be79d_48 (e : Evidence) :
    review check_0149c14be79d_48 e = .matched ↔ matched check_0149c14be79d_48 e :=
  matched_iff check_0149c14be79d_48 e
example : tests check_0149c14be79d_48 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《贵州省献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0d4f11084
原文节选
第二十九条（节选）　血站违反本条例，向医疗机构提供不符合国家规定标准的血液的，由县级以上人民政府卫生行政部门责令改正；
责令事项核对
-/
def check_fc22918bcd9f_29 : Rule := ⟨"血站违反本条例，向医疗机构提供不符合国家规定标准的血液的", "县级以上人民政府卫生行政部门", "", .unmarked, "改正"⟩
theorem rule_fc22918bcd9f_29 (e : Evidence) :
    review check_fc22918bcd9f_29 e = .matched ↔ matched check_fc22918bcd9f_29 e :=
  matched_iff check_fc22918bcd9f_29 e
example : tests check_fc22918bcd9f_29 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文节选
第七十二条（节选）　电梯维护保养单位违反本条例第三十四条的规定，未按要求移交电梯技术资料的，由县级以上人民政府市场监管部门责令限期改正；
限期指令核对
-/
def check_66b9ba44518c_72 : Rule := ⟨"电梯维护保养单位违反本条例第三十四条的规定，未按要求移交电梯技术资料的", "县级以上人民政府市场监管部门", "", .deadline, "改正"⟩
theorem rule_66b9ba44518c_72 (e : Evidence) :
    review check_66b9ba44518c_72 e = .matched ↔ matched check_66b9ba44518c_72 e :=
  matched_iff check_66b9ba44518c_72 e
example : tests check_66b9ba44518c_72 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《贵州省茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b32ad5230ac3
原文节选
第五十五条（节选）　违反本条例第十四条规定，茶树种植企业、农民专业合作经济组织、农业社会化服务组织未建立或者未按照规定保存生产记录的，或者伪造、变造生产记录的，由县级人民政府农业农村行政主管部门责令限期改正；
限期指令核对
-/
def check_4d625032bfb3_55 : Rule := ⟨"违反本条例第十四条规定，茶树种植企业、农民专业合作经济组织、农业社会化服务组织未建立或者未按照规定保存生产记录的，或者伪造、变造生产记录的", "县级人民政府农业农村行政主管部门", "", .deadline, "改正"⟩
theorem rule_4d625032bfb3_55 (e : Evidence) :
    review check_4d625032bfb3_55 e = .matched ↔ matched check_4d625032bfb3_55 e :=
  matched_iff check_4d625032bfb3_55 e
example : tests check_4d625032bfb3_55 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《贵州省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cdce3f0de6
原文节选
第四十一条（节选）　违反本条例规定，故意提供虚假见义勇为证明材料的，由有关部门责令限期改正；
限期指令核对
-/
def check_fd11b7e61055_41 : Rule := ⟨"违反本条例规定，故意提供虚假见义勇为证明材料的", "有关部门", "", .deadline, "改正"⟩
theorem rule_fd11b7e61055_41 (e : Evidence) :
    review check_fd11b7e61055_41 e = .matched ↔ matched check_fd11b7e61055_41 e :=
  matched_iff check_fd11b7e61055_41 e
example : tests check_fd11b7e61055_41 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文节选
第七十五条（节选）　违反本条例第十九条规定的，由市场监督管理部门责令改正；
责令事项核对
-/
def check_fe71c29d6ed8_75 : Rule := ⟨"违反本条例第十九条规定的", "市场监督管理部门", "", .unmarked, "改正"⟩
theorem rule_fe71c29d6ed8_75 (e : Evidence) :
    review check_fe71c29d6ed8_75 e = .matched ↔ matched check_fe71c29d6ed8_75 e :=
  matched_iff check_fe71c29d6ed8_75 e
example : tests check_fe71c29d6ed8_75 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
