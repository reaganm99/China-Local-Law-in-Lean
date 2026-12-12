import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《南昌市促进发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c976860fa5
原文节选
第十六条（节选）　违反本条例规定，在本市城市规划区和县人民政府所在地的镇规划区范围内生产粘土砖的，由新型墙体材料管理机构责令限期改正；
限期指令核对
-/
def check_7bbd16edca40_16 : Rule := ⟨"违反本条例规定，在本市城市规划区和县人民政府所在地的镇规划区范围内生产粘土砖的", "新型墙体材料管理机构", "", .deadline, "改正"⟩
theorem rule_7bbd16edca40_16 (e : Evidence) :
    review check_7bbd16edca40_16 e = .matched ↔ matched check_7bbd16edca40_16 e :=
  matched_iff check_7bbd16edca40_16 e
example : tests check_7bbd16edca40_16 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《南昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818df2759a4
原文节选
第五十条（节选）　违反本条例规定，在禁止区域从事犬只销售经营活动的，由市场和质量监督管理部门责令改正；
责令事项核对
-/
def check_9646b249413f_50 : Rule := ⟨"违反本条例规定，在禁止区域从事犬只销售经营活动的", "市场和质量监督管理部门", "", .unmarked, "改正"⟩
theorem rule_9646b249413f_50 (e : Evidence) :
    review check_9646b249413f_50 e = .matched ↔ matched check_9646b249413f_50 e :=
  matched_iff check_9646b249413f_50 e
example : tests check_9646b249413f_50 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《南昌市军山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874bd9932a7
原文节选
第三十二条（节选）　违反本条例规定，在军山湖保护范围内新建、改建、扩建畜禽养殖场的，由进贤县人民政府责令停止违法行为，
责令事项核对
-/
def check_ec0337586ab5_32 : Rule := ⟨"违反本条例规定，在军山湖保护范围内新建、改建、扩建畜禽养殖场的", "进贤县人民政府", "", .unmarked, "停止违法行为"⟩
theorem rule_ec0337586ab5_32 (e : Evidence) :
    review check_ec0337586ab5_32 e = .matched ↔ matched check_ec0337586ab5_32 e :=
  matched_iff check_ec0337586ab5_32 e
example : tests check_ec0337586ab5_32 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《南昌市城乡规划管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817503457e4
原文节选
第三十九条（节选）　违反本规定，未取得建设工程规划许可证进行建设的，由市、县城乡规划主管部门责令停止建设；
责令事项核对
-/
def check_452da1ed019b_39 : Rule := ⟨"违反本规定，未取得建设工程规划许可证进行建设的", "市、县城乡规划主管部门", "", .unmarked, "停止建设"⟩
theorem rule_452da1ed019b_39 (e : Evidence) :
    review check_452da1ed019b_39 e = .matched ↔ matched check_452da1ed019b_39 e :=
  matched_iff check_452da1ed019b_39 e
example : tests check_452da1ed019b_39 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《南昌市城乡规划管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817503457e4
原文节选
第四十条（节选）　违反本规定，未按照建设工程规划许可证的规定进行建设的，由市、县城乡规划主管部门责令停止建设；
责令事项核对
-/
def check_452da1ed019b_40 : Rule := ⟨"违反本规定，未按照建设工程规划许可证的规定进行建设的", "市、县城乡规划主管部门", "", .unmarked, "停止建设"⟩
theorem rule_452da1ed019b_40 (e : Evidence) :
    review check_452da1ed019b_40 e = .matched ↔ matched check_452da1ed019b_40 e :=
  matched_iff check_452da1ed019b_40 e
example : tests check_452da1ed019b_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《南昌市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019ddd6c78ee32ef
原文节选
第五十二条（节选）　违反本条例第三十四条规定，管线单位未在井盖上标明管线单位名称或者相关专业标志的，由城市管理主管部门责令限期改正；
限期指令核对
-/
def check_34d68d0bc6cb_52 : Rule := ⟨"违反本条例第三十四条规定，管线单位未在井盖上标明管线单位名称或者相关专业标志的", "城市管理主管部门", "", .deadline, "改正"⟩
theorem rule_34d68d0bc6cb_52 (e : Evidence) :
    review check_34d68d0bc6cb_52 e = .matched ↔ matched check_34d68d0bc6cb_52 e :=
  matched_iff check_34d68d0bc6cb_52 e
example : tests check_34d68d0bc6cb_52 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《南昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bb7065ce2
原文节选
第四十条（节选）　违反本条例规定，建筑垃圾消纳场设置的洗车槽、车辆冲洗设备、沉淀池未使用的，由城市管理行政执法部门责令改正，
责令事项核对
-/
def check_d6e0ab594e11_40 : Rule := ⟨"违反本条例规定，建筑垃圾消纳场设置的洗车槽、车辆冲洗设备、沉淀池未使用的", "城市管理行政执法部门", "", .unmarked, "改正"⟩
theorem rule_d6e0ab594e11_40 (e : Evidence) :
    review check_d6e0ab594e11_40 e = .matched ↔ matched check_d6e0ab594e11_40 e :=
  matched_iff check_d6e0ab594e11_40 e
example : tests check_d6e0ab594e11_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《南昌市散装水泥应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817e6a85886
原文节选
第二十七条（节选）　违反本条例规定，擅自设立预拌混凝土生产企业（搅拌站）、预拌砂浆生产企业不符合布点方案的，由散装水泥管理机构责令限期改正；
限期指令核对
-/
def check_1f655f44a267_27 : Rule := ⟨"违反本条例规定，擅自设立预拌混凝土生产企业（搅拌站）、预拌砂浆生产企业不符合布点方案的", "散装水泥管理机构", "", .deadline, "改正"⟩
theorem rule_1f655f44a267_27 (e : Evidence) :
    review check_1f655f44a267_27 e = .matched ↔ matched check_1f655f44a267_27 e :=
  matched_iff check_1f655f44a267_27 e
example : tests check_1f655f44a267_27 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《南昌市机动车和非道路移动机械排放污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a21fe7254981
原文节选
第十五条（节选）　违反本规定第七条第一款规定，非道路移动机械所有人未进行信息登记的，由市人民政府生态环境主管部门责令限期改正；
限期指令核对
-/
def check_f786fecdf63c_15 : Rule := ⟨"违反本规定第七条第一款规定，非道路移动机械所有人未进行信息登记的", "市人民政府生态环境主管部门", "", .deadline, "改正"⟩
theorem rule_f786fecdf63c_15 (e : Evidence) :
    review check_f786fecdf63c_15 e = .matched ↔ matched check_f786fecdf63c_15 e :=
  matched_iff check_f786fecdf63c_15 e
example : tests check_f786fecdf63c_15 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《南昌市机动车和非道路移动机械排放污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a21fe7254981
原文节选
第十六条（节选）　违反本规定第九条第一款规定，施工单位未核验信息登记、排放检验情况或者建立管理台账的，由市人民政府生态环境主管部门责令限期改正；
限期指令核对
-/
def check_f786fecdf63c_16 : Rule := ⟨"违反本规定第九条第一款规定，施工单位未核验信息登记、排放检验情况或者建立管理台账的", "市人民政府生态环境主管部门", "", .deadline, "改正"⟩
theorem rule_f786fecdf63c_16 (e : Evidence) :
    review check_f786fecdf63c_16 e = .matched ↔ matched check_f786fecdf63c_16 e :=
  matched_iff check_f786fecdf63c_16 e
example : tests check_f786fecdf63c_16 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文节选
第五十三条（节选）　违反本条例第十九条第一项的规定，对自有气瓶不按照规定标明专用的识别标识的，由燃气主管部门责令限期改正；
限期指令核对
-/
def check_dfc427545f59_53 : Rule := ⟨"违反本条例第十九条第一项的规定，对自有气瓶不按照规定标明专用的识别标识的", "燃气主管部门", "", .deadline, "改正"⟩
theorem rule_dfc427545f59_53 (e : Evidence) :
    review check_dfc427545f59_53 e = .matched ↔ matched check_dfc427545f59_53 e :=
  matched_iff check_dfc427545f59_53 e
example : tests check_dfc427545f59_53 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《南昌市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817defc587c
原文节选
第四十四条（节选）　违反本条例规定，企业未对本单位的职工和准备录用的人员实施职业教育的，由市、县（区）人民政府责令改正；
责令事项核对
-/
def check_d4e08f31507b_44 : Rule := ⟨"违反本条例规定，企业未对本单位的职工和准备录用的人员实施职业教育的", "市、县（区）人民政府", "", .unmarked, "改正"⟩
theorem rule_d4e08f31507b_44 (e : Evidence) :
    review check_d4e08f31507b_44 e = .matched ↔ matched check_d4e08f31507b_44 e :=
  matched_iff check_d4e08f31507b_44 e
example : tests check_d4e08f31507b_44 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
