import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《淮南市中小学校不动产保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d73586162c
原文节选
第十五条（节选）　违反本条例第十一条第二款规定，擅自改变中小学校不动产权属和用途的，由有关行政部门责令改正，
责令事项核对
-/
def check_e1c557807f48_15 : Rule := ⟨"违反本条例第十一条第二款规定，擅自改变中小学校不动产权属和用途的", "有关行政部门", "", .unmarked, "改正"⟩
theorem rule_e1c557807f48_15 (e : Evidence) :
    review check_e1c557807f48_15 e = .matched ↔ matched check_e1c557807f48_15 e :=
  matched_iff check_e1c557807f48_15 e
example : tests check_e1c557807f48_15 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《淮南市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e96a6d28c9
原文节选
第十八条（节选）　违反本条例第九条规定，侵占中小学校、幼儿园用地或者擅自改变用途的，由城乡规划、国土资源行政主管部门责令改正，
责令事项核对
-/
def check_1ac784f9fbd1_18 : Rule := ⟨"违反本条例第九条规定，侵占中小学校、幼儿园用地或者擅自改变用途的", "城乡规划、国土资源行政主管部门", "", .unmarked, "改正"⟩
theorem rule_1ac784f9fbd1_18 (e : Evidence) :
    review check_1ac784f9fbd1_18 e = .matched ↔ matched check_1ac784f9fbd1_18 e :=
  matched_iff check_1ac784f9fbd1_18 e
example : tests check_1ac784f9fbd1_18 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《淮南市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b84855953404d
原文节选
第十八条（节选）　违反本条例第七条第二项规定，餐饮服务经营者未主动对消费者进行反餐饮浪费提示提醒的，由市场监督管理部门责令改正，
责令事项核对
-/
def check_6d7eafdbf981_18 : Rule := ⟨"违反本条例第七条第二项规定，餐饮服务经营者未主动对消费者进行反餐饮浪费提示提醒的", "市场监督管理部门", "", .unmarked, "改正"⟩
theorem rule_6d7eafdbf981_18 (e : Evidence) :
    review check_6d7eafdbf981_18 e = .matched ↔ matched check_6d7eafdbf981_18 e :=
  matched_iff check_6d7eafdbf981_18 e
example : tests check_6d7eafdbf981_18 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《淮南市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b84855953404d
原文节选
第二十条（节选）　违反本条例第十二条规定，设有食堂的机关、人民团体和事业单位等公共机构未制定或者未实施反餐饮浪费措施的，由机关事务管理部门责令改正，
责令事项核对
-/
def check_6d7eafdbf981_20 : Rule := ⟨"违反本条例第十二条规定，设有食堂的机关、人民团体和事业单位等公共机构未制定或者未实施反餐饮浪费措施的", "机关事务管理部门", "", .unmarked, "改正"⟩
theorem rule_6d7eafdbf981_20 (e : Evidence) :
    review check_6d7eafdbf981_20 e = .matched ↔ matched check_6d7eafdbf981_20 e :=
  matched_iff check_6d7eafdbf981_20 e
example : tests check_6d7eafdbf981_20 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《淮南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7adbf26dd
原文节选
第四十四条（节选）　未取得建设工程规划许可证或者未按照建设工程规划许可证规定进行建设的，由城市管理行政执法部门责令停止建设。
责令事项核对
-/
def check_52f23aa4c87d_44 : Rule := ⟨"未取得建设工程规划许可证或者未按照建设工程规划许可证规定进行建设的", "城市管理行政执法部门", "", .unmarked, "停止建设"⟩
theorem rule_52f23aa4c87d_44 (e : Evidence) :
    review check_52f23aa4c87d_44 e = .matched ↔ matched check_52f23aa4c87d_44 e :=
  matched_iff check_52f23aa4c87d_44 e
example : tests check_52f23aa4c87d_44 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《淮南市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a77542eb8
原文节选
第三十五条（节选）　违反本条例规定，非法取用消防用水、擅自在城市公共供水管道上取水或采用其他形式盗用城市公共供水的，由公用事业行政主管部门责令限期改正，
限期指令核对
-/
def check_62594e7cd1ca_35 : Rule := ⟨"违反本条例规定，非法取用消防用水、擅自在城市公共供水管道上取水或采用其他形式盗用城市公共供水的", "公用事业行政主管部门", "", .deadline, "改正"⟩
theorem rule_62594e7cd1ca_35 (e : Evidence) :
    review check_62594e7cd1ca_35 e = .matched ↔ matched check_62594e7cd1ca_35 e :=
  matched_iff check_62594e7cd1ca_35 e
example : tests check_62594e7cd1ca_35 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《淮南市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a77542eb8
原文节选
第三十七条（节选）　违反本条例规定，供水工程或二次供水设施竣工未经验收或验收不合格投入使用的，由公用事业行政主管部门责令改正；
责令事项核对
-/
def check_62594e7cd1ca_37 : Rule := ⟨"违反本条例规定，供水工程或二次供水设施竣工未经验收或验收不合格投入使用的", "公用事业行政主管部门", "", .unmarked, "改正"⟩
theorem rule_62594e7cd1ca_37 (e : Evidence) :
    review check_62594e7cd1ca_37 e = .matched ↔ matched check_62594e7cd1ca_37 e :=
  matched_iff check_62594e7cd1ca_37 e
example : tests check_62594e7cd1ca_37 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《淮南市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da20e166752c
原文节选
第二十六条（节选）　违反本条例第十条第一款规定，工程建设项目竣工时未达到核定的绿化标准的，由城市绿化行政主管部门责令限期改正，
限期指令核对
-/
def check_108a9d5d5014_26 : Rule := ⟨"违反本条例第十条第一款规定，工程建设项目竣工时未达到核定的绿化标准的", "城市绿化行政主管部门", "", .deadline, "改正"⟩
theorem rule_108a9d5d5014_26 (e : Evidence) :
    review check_108a9d5d5014_26 e = .matched ↔ matched check_108a9d5d5014_26 e :=
  matched_iff check_108a9d5d5014_26 e
example : tests check_108a9d5d5014_26 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《淮南市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da20e166752c
原文节选
第二十七条（节选）　违反本条例第十七条第六项规定，工程建设项目配套绿化工程未与主体工程同步交付使用的，由城市绿化行政主管部门责令限期改正。
限期指令核对
-/
def check_108a9d5d5014_27 : Rule := ⟨"违反本条例第十七条第六项规定，工程建设项目配套绿化工程未与主体工程同步交付使用的", "城市绿化行政主管部门", "", .deadline, "改正"⟩
theorem rule_108a9d5d5014_27 (e : Evidence) :
    review check_108a9d5d5014_27 e = .matched ↔ matched check_108a9d5d5014_27 e :=
  matched_iff check_108a9d5d5014_27 e
example : tests check_108a9d5d5014_27 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《淮南市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4177c231d
原文节选
第三十八条（节选）　违反本条例第二十一条规定，收取与学龄前儿童入学挂钩赞助费的，由教育行政部门责令改正，
责令事项核对
-/
def check_ce006ee71984_38 : Rule := ⟨"违反本条例第二十一条规定，收取与学龄前儿童入学挂钩赞助费的", "教育行政部门", "", .unmarked, "改正"⟩
theorem rule_ce006ee71984_38 (e : Evidence) :
    review check_ce006ee71984_38 e = .matched ↔ matched check_ce006ee71984_38 e :=
  matched_iff check_ce006ee71984_38 e
example : tests check_ce006ee71984_38 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《淮南市寿州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855b0433151e
原文节选
第二十八条（节选）　违反本条例第二十一条规定的，由寿县人民政府文物部门责令改正，
责令事项核对
-/
def check_946d9b13395d_28 : Rule := ⟨"违反本条例第二十一条规定的", "寿县人民政府文物部门", "", .unmarked, "改正"⟩
theorem rule_946d9b13395d_28 (e : Evidence) :
    review check_946d9b13395d_28 e = .matched ↔ matched check_946d9b13395d_28 e :=
  matched_iff check_946d9b13395d_28 e
example : tests check_946d9b13395d_28 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《淮南市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855b8e9e2ecd
原文节选
第二十五条（节选）　违反本条例第十四条、第十五条、第十六条、第十七条、第十八条规定，城市房屋建筑及市政基础设施的建设、拆除工程施工过程中未采取扬尘污染防治措施的，由住房和城乡建设部门责令改正，
责令事项核对
-/
def check_a2f3a4273e43_25 : Rule := ⟨"违反本条例第十四条、第十五条、第十六条、第十七条、第十八条规定，城市房屋建筑及市政基础设施的建设、拆除工程施工过程中未采取扬尘污染防治措施的", "住房和城乡建设部门", "", .unmarked, "改正"⟩
theorem rule_a2f3a4273e43_25 (e : Evidence) :
    review check_a2f3a4273e43_25 e = .matched ↔ matched check_a2f3a4273e43_25 e :=
  matched_iff check_a2f3a4273e43_25 e
example : tests check_a2f3a4273e43_25 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《淮南市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d8b5a5e5e26
原文节选
第二十二条（节选）　违反本条例第九条规定，擅自拆除机动车和非道路移动机械排放污染控制装置、破坏车载排放诊断系统等设备的，由生态环境行政主管部门责令改正，
责令事项核对
-/
def check_f7d4b1485ddf_22 : Rule := ⟨"违反本条例第九条规定，擅自拆除机动车和非道路移动机械排放污染控制装置、破坏车载排放诊断系统等设备的", "生态环境行政主管部门", "", .unmarked, "改正"⟩
theorem rule_f7d4b1485ddf_22 (e : Evidence) :
    review check_f7d4b1485ddf_22 e = .matched ↔ matched check_f7d4b1485ddf_22 e :=
  matched_iff check_f7d4b1485ddf_22 e
example : tests check_f7d4b1485ddf_22 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《淮南市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d8b5a5e5e26
原文节选
第二十六条（节选）　违反本条例第十七条规定，使用未经编码登记的非道路移动机械的，由生态环境行政主管部门责令改正，
责令事项核对
-/
def check_f7d4b1485ddf_26 : Rule := ⟨"违反本条例第十七条规定，使用未经编码登记的非道路移动机械的", "生态环境行政主管部门", "", .unmarked, "改正"⟩
theorem rule_f7d4b1485ddf_26 (e : Evidence) :
    review check_f7d4b1485ddf_26 e = .matched ↔ matched check_f7d4b1485ddf_26 e :=
  matched_iff check_f7d4b1485ddf_26 e
example : tests check_f7d4b1485ddf_26 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《淮南市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d8b5a5e5e26
原文节选
第二十七条（节选）　违反本条例第十八条规定，在市人民政府划定的高排放非道路移动机械禁用区内使用高排放非道路移动机械的，由生态环境行政主管部门责令改正，
责令事项核对
-/
def check_f7d4b1485ddf_27 : Rule := ⟨"违反本条例第十八条规定，在市人民政府划定的高排放非道路移动机械禁用区内使用高排放非道路移动机械的", "生态环境行政主管部门", "", .unmarked, "改正"⟩
theorem rule_f7d4b1485ddf_27 (e : Evidence) :
    review check_f7d4b1485ddf_27 e = .matched ↔ matched check_f7d4b1485ddf_27 e :=
  matched_iff check_f7d4b1485ddf_27 e
example : tests check_f7d4b1485ddf_27 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《淮南市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831c005d5660f0
原文节选
第二十七条（节选）　违反本条例第十五条第七项规定，电梯维护保养单位更改软件程序、变动硬件设施，影响电梯正常使用和安全运行的，由市场监督管理部门责令改正，
责令事项核对
-/
def check_36bb9d6bc32e_27 : Rule := ⟨"违反本条例第十五条第七项规定，电梯维护保养单位更改软件程序、变动硬件设施，影响电梯正常使用和安全运行的", "市场监督管理部门", "", .unmarked, "改正"⟩
theorem rule_36bb9d6bc32e_27 (e : Evidence) :
    review check_36bb9d6bc32e_27 e = .matched ↔ matched check_36bb9d6bc32e_27 e :=
  matched_iff check_36bb9d6bc32e_27 e
example : tests check_36bb9d6bc32e_27 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
